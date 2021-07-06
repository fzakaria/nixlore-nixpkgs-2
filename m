From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightwalletd: init at 0.4.7
Date: Tue, 06 Jul 2021 00:14:47 +0000
Message-ID: <129351.rc664162899@nixpkgs.nixlore.dev>
In-Reply-To: <129351.patch.2a397ca36af3@nixpkgs.nixlore.dev>
References: <129351@nixpkgs.nixlore.dev> <129351.patch.2a397ca36af3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129351#discussion_r664162899
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/lightwalletd/default.nix b/pkgs/applications/blockchains/lightwalletd/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +
> +  vendorSha256 = null;
> +
> +  ldflags = [
> +    "-s" "-w"
> +    "-X github.com/zcash/lightwalletd/common.Version=v${version}"
> +    "-X github.com/zcash/lightwalletd/common.GitCommit=a4cc08b89eddd88befc36931422c53e4d4190185"

That won't get automatically updated. Can we just set this to the version or blank instead? That would be a lot easier for us.
