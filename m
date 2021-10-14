From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qcoro: init at 0.3.0
Date: Thu, 14 Oct 2021 07:51:33 +0000
Message-ID: <141581.rc728725346@nixpkgs.nixlore.dev>
In-Reply-To: <141581.patch.16ffcc8f5471@nixpkgs.nixlore.dev>
References: <141581@nixpkgs.nixlore.dev> <141581.patch.16ffcc8f5471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141581#discussion_r728725346
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qcoro/default.nix b/pkgs/development/libraries/qcoro/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +mkDerivation rec {
> +  pname = "qcoro";
> +  version = "0.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "danvratil";
> +    repo = "qcoro";
> +    rev = "958003b75afb13d158e903da99dc70a71eee3266";

```suggestion
    rev = "v${version}";
```

I think this makes it easier to keep version and tag in sync.
