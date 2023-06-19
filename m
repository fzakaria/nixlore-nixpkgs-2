From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdatachannel: init at 0.18.5
Date: Mon, 19 Jun 2023 16:41:15 +0000
Message-ID: <237099.rc1234273313@nixpkgs.nixlore.dev>
In-Reply-To: <237099.patch.840afa1db7fc@nixpkgs.nixlore.dev>
References: <237099@nixpkgs.nixlore.dev> <237099.patch.840afa1db7fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237099#discussion_r1234273313
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdatachannel/default.nix b/pkgs/development/libraries/libdatachannel/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  version = "0.18.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "paullouisageneau";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-kSK+5gFMG6tq89R1m08gNBKPdwyR/mLEDhWXQ/uk34o=";
> +    fetchSubmodules = true;

```suggestion
```
Let's not vendor dependencies if possible, see postPatch suggestion below
