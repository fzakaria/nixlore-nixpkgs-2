From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lokinet: init at 0.9.9
Date: Thu, 30 Jun 2022 13:29:51 +0000
Message-ID: <175335.rc911029490@nixpkgs.nixlore.dev>
In-Reply-To: <175335.patch.461bdf0a7abd@nixpkgs.nixlore.dev>
References: <175335@nixpkgs.nixlore.dev> <175335.patch.461bdf0a7abd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175335#discussion_r911029490
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/lokinet/default.nix b/pkgs/applications/networking/p2p/lokinet/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  version = "0.9.9";
> +
> +  src = fetchFromGitHub {
> +    owner = "oxen-io";
> +    repo = "lokinet";
> +    rev = "v${version}";
> +    sha256 = "AaGsRg9S9Cng9emI/mN09QSOIRbE+x3916clWAwLnRs=";
> +    fetchSubmodules = true;

```suggestion
    fetchSubmodules = true;
    sha256 = "sha256-d4c2kzc/8WRKeGZjnqgmKEMB0gTAnPIfEnXpjYo04Qo=";
```
