From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djv: init at 2.0.8-unstable-2021-07-31
Date: Mon, 02 Aug 2021 09:29:08 +0000
Message-ID: <132309.rc680817698@nixpkgs.nixlore.dev>
In-Reply-To: <132309.patch.41d6e94bdf9f@nixpkgs.nixlore.dev>
References: <132309@nixpkgs.nixlore.dev> <132309.patch.41d6e94bdf9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132309#discussion_r680817698
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/djv/default.nix b/pkgs/applications/graphics/djv/default.nix
> @@ -0,0 +1,168 @@
> [...]
> +  # jump onto the next release once it's available.
> +  djvVersion = "2.0.8-unstable-2021-07-31";
> +
> +  djvSrc = fetchFromGitHub {
> +    owner = "darbyjohnston";
> +    repo = "djv";
> +
> +    rev = "ae31712c4f2802a874217ac194bde26287993934";

```suggestion
    repo = "djv";
    rev = "ae31712c4f2802a874217ac194bde26287993934";
```
