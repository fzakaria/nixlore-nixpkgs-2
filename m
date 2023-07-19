From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 20.10.23 -> 20.10.25
Date: Wed, 19 Jul 2023 18:31:17 +0000
Message-ID: <244312.rc1268514822@nixpkgs.nixlore.dev>
In-Reply-To: <244312.rc1268345880@nixpkgs.nixlore.dev>
References: <244312@nixpkgs.nixlore.dev> <244312.rc1268345880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244312#discussion_r1268514822
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -272,15 +272,15 @@ rec {
> [...]
> +    version = "20.10.24";
>      cliRev = "v${version}";
> -    cliHash = "sha256-fNaRpstyG90Jzq3+U2A42Jj+ixb+m7tXLioIcsegPbQ=";
> +    cliHash = "sha256-Q3J5xJ0k70s56dl+Nxp9mc7ig6F9A2cbRNvwfLvpjzo=";
>      mobyRev = "v${version}";
> -    mobyHash = "sha256-nBPw/M4VC9XeZ9S33HWdWSjY2J2mYpI/TPOzvLjSmJM=";
> +    mobyHash = "sha256-7s9RfLsw88aCsHr1ldjTU2Dx66Edv51Flh4uIsmsBYY=";
>      runcRev = "v1.1.4";

Going by the release notes, if those are incorrect please disregard ![image](https://github.com/NixOS/nixpkgs/assets/35892750/012691ae-15a4-4cff-8ed3-f6db5b92759f)
