From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.horizon-eda: init at 2.5.0
Date: Tue, 17 Oct 2023 20:38:02 +0000
Message-ID: <250633.rc1362739561@nixpkgs.nixlore.dev>
In-Reply-To: <250633.patch.4c6208810136@nixpkgs.nixlore.dev>
References: <250633@nixpkgs.nixlore.dev> <250633.patch.4c6208810136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250633#discussion_r1362739561
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/horizon-eda/base.nix b/pkgs/applications/science/electronics/horizon-eda/base.nix
> @@ -0,0 +1,58 @@
> [...]
> +  pname = "horizon-eda";
> +  version = "2.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "horizon-eda";
> +    repo = "horizon";
> +    rev = "v${version}";
> +    sha256 = "sha256-UcjbDJR6shyETpanNkRoH8LF8r6gFjsyNHVSCMHKqS8=";

```suggestion
    hash = "sha256-UcjbDJR6shyETpanNkRoH8LF8r6gFjsyNHVSCMHKqS8=";
```
