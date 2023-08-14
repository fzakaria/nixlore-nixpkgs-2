From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immer: init at 0.8.0
Date: Mon, 14 Aug 2023 20:12:41 +0000
Message-ID: <248470.rc1293923844@nixpkgs.nixlore.dev>
In-Reply-To: <248470.patch.73187b798eab@nixpkgs.nixlore.dev>
References: <248470@nixpkgs.nixlore.dev> <248470.patch.73187b798eab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248470#discussion_r1293923844
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/immer/default.nix b/pkgs/development/libraries/immer/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  pname = "immer";
> +  version = "0.8.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "arximboldi";
> +    repo = "immer";
> +    rev = "v${version}";
> +    sha256 = "sha256-R0C6hN50eyFSv10L/Q0tRdnUrRvze+eRXPrlAQsddYY=";

```suggestion
    hash = "sha256-R0C6hN50eyFSv10L/Q0tRdnUrRvze+eRXPrlAQsddYY=";
```
