From: "StephenWithPH" <StephenWithPH@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LAStools: init at 201003
Date: Tue, 10 Nov 2020 18:29:30 +0000
Message-ID: <103253.rc520779040@nixpkgs.nixlore.dev>
In-Reply-To: <103253.rc520416031@nixpkgs.nixlore.dev>
References: <103253@nixpkgs.nixlore.dev> <103253.rc520416031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103253#discussion_r520779040
X-GitHub-Login: StephenWithPH
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/LAStools/default.nix b/pkgs/development/libraries/LAStools/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  version = "201003";
> +  name = "LAStools-${version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "LAStools";
> +    repo = "LAStools";
> +    rev = "635b76b42cc4912762da31b92f875df5310e1714";

No.

![Screenshot from 2020-11-10 10-24-36](https://user-images.githubusercontent.com/2990492/98715530-25432000-233f-11eb-9556-f795c9e84120.png)

But the project seems to communicate releases by date: https://lastools.github.io/download/CHANGES.txt
