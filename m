From: "StephenWithPH" <StephenWithPH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LAStools: init at 201003
Date: Wed, 11 Nov 2020 01:28:28 +0000
Message-ID: <103253.rc520994438@nixpkgs.nixlore.dev>
In-Reply-To: <103253.rc520966620@nixpkgs.nixlore.dev>
References: <103253@nixpkgs.nixlore.dev> <103253.rc520966620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103253#discussion_r520994438
X-GitHub-Login: StephenWithPH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/LAStools/default.nix b/pkgs/development/libraries/LAStools/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    owner = "LAStools";
> +    repo = "LAStools";
> +    rev = "635b76b42cc4912762da31b92f875df5310e1714";
> +    sha256 = "0682ca3bp51lmfp46vsjnd1bqpn05g95pf4kclvjv1y8qivkxsaq";
> +  };
> +
> +  patches = [
> +    ./drop-64-suffix.patch

fixed in 29ab7eaacd27d06c235b811114ed12374c6d68e0
