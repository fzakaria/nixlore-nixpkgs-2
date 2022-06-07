From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anime-downloader: init at 5.0.14
Date: Tue, 07 Jun 2022 02:26:18 +0000
Message-ID: <176331.rc890709918@nixpkgs.nixlore.dev>
In-Reply-To: <176331.patch.41b5af8b6595@nixpkgs.nixlore.dev>
References: <176331@nixpkgs.nixlore.dev> <176331.patch.41b5af8b6595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176331#discussion_r890709918
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/anime-downloader/default.nix b/pkgs/applications/video/anime-downloader/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  pname = "anime-downloader";
> +  version = "5.0.14";
> +  src = fetchFromGitHub ({
> +    owner = "anime-dl";
> +    repo = "anime-downloader";
> +    rev = "a509e4a8054665180bb2f172b3c0883a5a7da0ce";
> +    sha256 = "sha256-Uk2mtsSrb8fCD9JCFzvLBzMEB7ViVDrKPSOKy9ALJ6o=";
> +  });

```suggestion

  src = fetchFromGitHub {
    owner = "anime-dl";
    repo = "anime-downloader";
    rev = "a509e4a8054665180bb2f172b3c0883a5a7da0ce";
    sha256 = "sha256-Uk2mtsSrb8fCD9JCFzvLBzMEB7ViVDrKPSOKy9ALJ6o=";
  };
```
