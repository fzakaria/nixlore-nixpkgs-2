From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] downonspot: init at unstable-2021-10-11
Date: Mon, 15 Nov 2021 10:32:36 +0000
Message-ID: <141494.rc749193725@nixpkgs.nixlore.dev>
In-Reply-To: <141494.patch.1c3ab9841149@nixpkgs.nixlore.dev>
References: <141494@nixpkgs.nixlore.dev> <141494.patch.1c3ab9841149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141494#discussion_r749193725
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/downonspot/default.nix b/pkgs/applications/misc/downonspot/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "oSumAtrIX";
> +    repo = "DownOnSpot";
> +    rev = "9d78ea2acad4dfe653a895a1547ad0abe7c5b47a";
> +    sha256 = "03g99yx9sldcg3i6hvpdxyk70f09f8kfj3kh283vl09b1a2c477w";
> +  };
> +
> +  cargoSha256 = "sha256:0k200p6wgwb60ax1r8mjn3aq08zxpkqbfqpi3b25zi3xf83my44d";

```suggestion
  cargoSha256 = "0k200p6wgwb60ax1r8mjn3aq08zxpkqbfqpi3b25zi3xf83my44d";
```
