From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] concord: init at 2.2.0
Date: Wed, 29 Mar 2023 11:14:26 +0000
Message-ID: <223718.rc1151774219@nixpkgs.nixlore.dev>
In-Reply-To: <223718.patch.78065cd389e8@nixpkgs.nixlore.dev>
References: <223718@nixpkgs.nixlore.dev> <223718.patch.78065cd389e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223718#discussion_r1151774219
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/concord/default.nix b/pkgs/development/libraries/concord/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  pname = "concord";
> +  version = "2.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "cogmasters";
> +    repo = "concord";
> +    rev = "v${version}";
> +    sha256 = "sha256-+nuVyqA/V/J6DWAeIs9Pv90ry3px1gJsF460qvfSEH8=";

```suggestion
    hash = "sha256-+nuVyqA/V/J6DWAeIs9Pv90ry3px1gJsF460qvfSEH8=";
```
