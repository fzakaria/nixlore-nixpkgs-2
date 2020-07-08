From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-tool: Init at unstable-2020-05-19
Date: Wed, 08 Jul 2020 08:41:46 +0000
Message-ID: <92657.rc451380559@nixpkgs.nixlore.dev>
In-Reply-To: <92657.rc451358134@nixpkgs.nixlore.dev>
References: <92657@nixpkgs.nixlore.dev> <92657.rc451358134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92657#discussion_r451380559
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/cc-tool/default.nix b/pkgs/development/tools/misc/cc-tool/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "Command line tool for the Texas Instruments CC Debugger";
> +    longDescription = ''
> +      cc-tool provides support for Texas Instruments CC Debugger
> +    '';
> +    homepage = "https://github.com/dashesy/cc-tool";
> +    license = licenses.gpl2;
> +    platforms = with platforms; linux;

I do not have a macOS system available. I've added it to the available platforms, so it would be great if you can test it.
If no CC debugger is available, it will print:
```
  CC Debugger device not found
```
