From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Misc cleanups and minor formatting
Date: Tue, 09 Nov 2021 15:07:18 +0000
Message-ID: <145101.rc745708099@nixpkgs.nixlore.dev>
In-Reply-To: <145101.patch.2c3c7cc34776@nixpkgs.nixlore.dev>
References: <145101@nixpkgs.nixlore.dev> <145101.patch.2c3c7cc34776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145101#discussion_r745708099
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/garmin-plugin/default.nix b/pkgs/applications/misc/garmin-plugin/default.nix
> @@ -1,28 +1,37 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "adiesner";
> +    repo = "GarminPlugin";
> +    rev = "V${version}";
>      sha256 = "15gads1fj4sj970m5960dgnhys41ksi4cm53ldkf67wn8dc9i4k0";
>    };
> +
>    sourceRoot = "GarminPlugin-${version}/src";

```suggestion
  sourceRoot = "src";
```
