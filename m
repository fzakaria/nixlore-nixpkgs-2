From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuclei: 2.9.6 -> 2.9.7
Date: Tue, 27 Jun 2023 02:55:25 +0000
Message-ID: <240018.rc1243080810@nixpkgs.nixlore.dev>
In-Reply-To: <240018.patch.1b83ce98d323@nixpkgs.nixlore.dev>
References: <240018@nixpkgs.nixlore.dev> <240018.patch.1b83ce98d323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240018#discussion_r1243080810
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/nuclei/default.nix b/pkgs/tools/security/nuclei/default.nix
> @@ -36,6 +36,7 @@ buildGoModule rec {
>      homepage = "https://github.com/projectdiscovery/nuclei";
>      changelog = "https://github.com/projectdiscovery/nuclei/releases/tag/v${version}";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ fab ];
> +    maintainers = with maintainers; [ fab Misaka13514 ];
> +    platforms = with platforms; unix ++ windows;

`buildGoModule` [defaults](https://github.com/NixOS/nixpkgs/blob/1c9db9710cb23d60570ad4d7ab829c2d34403de3/pkgs/build-support/go/module.nix#L295) to `go.meta.platforms`, I'm not sure that this does anything

```suggestion
```
