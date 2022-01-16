From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nordzy-icon-theme: init at unstable-2021-12-14
Date: Sun, 16 Jan 2022 13:52:02 +0000
Message-ID: <150488.rc785444204@nixpkgs.nixlore.dev>
In-Reply-To: <150488.patch.c42362918379@nixpkgs.nixlore.dev>
References: <150488@nixpkgs.nixlore.dev> <150488.patch.c42362918379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150488#discussion_r785444204
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/nordzy-icon-theme/default.nix b/pkgs/data/icons/nordzy-icon-theme/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  pname = "nordzy-icon-theme";
> +  version = "unstable-2021-12-14";
> +
> +  src = fetchFromGitHub {
> +    owner = "alvatip";
> +    repo = "Nordzy-icon";
> +    rev = "5c247a4f19cf9849615631d1bf77727b945b634e";
> +    sha256 = "Jqn5CF80xlYJ7H4qI1VEj91vcKPPoMXP5+sPs0ksiC4=";

```suggestion
    rev = "ee5d01733fb69c05f5f4531105036148c47f9419";
    sha256 = "HRBPBZ3Q3ZHRcGcI1zxOI2PWO9/dkkOu9JdOdpIQxac=";
```
Use the latest revision.
