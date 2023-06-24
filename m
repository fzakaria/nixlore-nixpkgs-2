From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: misc fixes
Date: Sat, 24 Jun 2023 18:18:24 +0000
Message-ID: <239622.rc1240913291@nixpkgs.nixlore.dev>
In-Reply-To: <239622.patch.ee8ba995a746@nixpkgs.nixlore.dev>
References: <239622@nixpkgs.nixlore.dev> <239622.patch.ee8ba995a746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239622#discussion_r1240913291
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update-dotnet-lockfiles.nix b/maintainers/scripts/update-dotnet-lockfiles.nix
> @@ -0,0 +1,63 @@
> +{}:
> +

You should add some comments explaining what this script does, and what is it's purpose (ie. testing if changes to dotnet infrastructure don't change lockfiles).

Maybe add a warning that commiting global lockfile regenerations is not recommended
