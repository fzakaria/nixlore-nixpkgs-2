From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexbinhex: init at 1.1
Date: Thu, 24 Aug 2023 14:04:44 +0000
Message-ID: <245844.rc1304390328@nixpkgs.nixlore.dev>
In-Reply-To: <245844.r1572687059@nixpkgs.nixlore.dev>
References: <245844@nixpkgs.nixlore.dev> <245844.r1572687059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245844#discussion_r1304390328
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hexbinhex/default.nix b/pkgs/tools/misc/hexbinhex/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    cp ./nistoddball2bin $out/bin
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/dj-on-github/hexbinhex";
> +    description = ''Six utility programs to convert between hex, binary, ascii-binary
> +      and the oddball NIST format for 90B testing.'';

It is more common to see this style of line wrapping in Nixpkgs. This is however just a nit. Don't feel obligated to change it.
```suggestion
    description = ''
      Six utility programs to convert between hex, binary, ascii-binary
      and the oddball NIST format for 90B testing.
    '';
```
