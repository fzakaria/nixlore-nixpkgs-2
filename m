From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hamster: init at 3.0.2
Date: Wed, 10 Jun 2020 16:14:16 +0000
Message-ID: <90051.rc438247226@nixpkgs.nixlore.dev>
In-Reply-To: <90051.patch.9c95e8150ab9@nixpkgs.nixlore.dev>
References: <90051@nixpkgs.nixlore.dev> <90051.patch.9c95e8150ab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90051#discussion_r438247226
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hamster/default.nix b/pkgs/applications/misc/hamster/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  '';
> +
> +  postFixup = ''
> +    wrapPythonProgramsIn $out/libexec "$out $pythonPath"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Time Tracking Application";

Use sentence case for the description:
```suggestion
    description = "Time tracking application";
```
