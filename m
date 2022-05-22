From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Sun, 22 May 2022 14:11:24 +0000
Message-ID: <120479.rc878874892@nixpkgs.nixlore.dev>
In-Reply-To: <120479.patch.00bcf6729290@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev> <120479.patch.00bcf6729290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#discussion_r878874892
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/srt/default.nix b/pkgs/development/python-modules/srt/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  pythonImportsCheck = [ "srt" ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/cdown/srt";
> +    description = "Python library for working with SRT files";
> +    longDescription = ''
> +      srt is a tiny but featureful Python library for parsing, modifying, and composing SRT files.
> +    '';

I think we can fit this all in `description`:
```suggestion
    description = "A tiny but featureful Python library for parsing, modifying, and composing SRT files";
```
