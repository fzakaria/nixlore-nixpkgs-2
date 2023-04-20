From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ungoogled-chromium,chromium+llvm: use versionhistory.googleapis.com over omahaproxy.appspot.com, fix various update script issues
Date: Thu, 20 Apr 2023 18:52:47 +0000
Message-ID: <225281.rc1172972643@nixpkgs.nixlore.dev>
In-Reply-To: <225281.patch.93357bed0692@nixpkgs.nixlore.dev>
References: <225281@nixpkgs.nixlore.dev> <225281.patch.93357bed0692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225281#discussion_r1172972643
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/README.md b/pkgs/applications/networking/browsers/chromium/README.md
> @@ -39,6 +39,16 @@ update `upstream-info.json`. After updates it is important to test at least
>  `nixosTests.chromium` (or basic manual testing) and `google-chrome` (which
>  reuses `upstream-info.json`).
>  
> +Note: Due to the script downloading many large tarballs it might be
> +necessary to adjust the available tempfs size (it defaults to 10% of the

```suggestion
necessary to adjust the available tmpfs size (it defaults to 10% of the
```
