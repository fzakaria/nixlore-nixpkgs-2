From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add xschem and gaw
Date: Sat, 12 Mar 2022 16:27:58 +0000
Message-ID: <163849.rc825321966@nixpkgs.nixlore.dev>
In-Reply-To: <163849.patch.a40de4b14681@nixpkgs.nixlore.dev>
References: <163849@nixpkgs.nixlore.dev> <163849.patch.a40de4b14681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163849#discussion_r825321966
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/xschem/default.nix b/pkgs/applications/science/electronics/xschem/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pname = "xschem";
> +  version = "3.0.0";
> +
> +  src = fetchFromGitHub {
> +      owner = "StefanSchippers";
> +      repo = "xschem";
> +      rev = "${version}";
> +      sha256 = "sha256-C57jo8tAbiqQAgf4Xp2lpFGOr6F1knPpFcYxPiqSM4k=";

```suggestion
    owner = "StefanSchippers";
    repo = "xschem";
    rev = version;
    sha256 = "sha256-C57jo8tAbiqQAgf4Xp2lpFGOr6F1knPpFcYxPiqSM4k=";
```
