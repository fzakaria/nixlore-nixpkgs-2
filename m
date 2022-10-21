From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commit: init at 3.2.0
Date: Fri, 21 Oct 2022 22:58:37 +0000
Message-ID: <172568.rc1002235363@nixpkgs.nixlore.dev>
In-Reply-To: <172568.patch.6f9deb8c82c1@nixpkgs.nixlore.dev>
References: <172568@nixpkgs.nixlore.dev> <172568.patch.6f9deb8c82c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172568#discussion_r1002235363
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/commit/default.nix b/pkgs/applications/editors/commit/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    owner = "sonnyp";
> +    repo = "Commit";
> +    rev = "v${version}";
> +    hash = "sha256-nnjHuE7MzCuoPfCb4MA00BIzLPbhgR6mbeWYagmNjME=";
> +  };
> +
> +  patches = [
> +    ./always-use-latest.patch

```suggestion
    # Do not use absolute path in git config to avoid breakage after GC.
    ./always-use-latest.patch
```
