From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commit: init at 3.2.0
Date: Thu, 12 May 2022 02:14:13 +0000
Message-ID: <172568.rc870890561@nixpkgs.nixlore.dev>
In-Reply-To: <172568.patch.6f9deb8c82c1@nixpkgs.nixlore.dev>
References: <172568@nixpkgs.nixlore.dev> <172568.patch.6f9deb8c82c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172568#discussion_r870890561
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/commit/default.nix b/pkgs/applications/editors/commit/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    owner = "sonnyp";
> +    repo = "Commit";
> +    rev = "v${version}";
> +    hash = "sha256-nnjHuE7MzCuoPfCb4MA00BIzLPbhgR6mbeWYagmNjME=";
> +  };
> +
> +  patches = [
> +    ./always-use-latest.patch

It will be nice to document what the patch is for with a short comment.
