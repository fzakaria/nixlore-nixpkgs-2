From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: 3.0.0 -> 3.0.1
Date: Fri, 19 Feb 2021 15:26:24 +0000
Message-ID: <113662.rc579267655@nixpkgs.nixlore.dev>
In-Reply-To: <113662.rc578866396@nixpkgs.nixlore.dev>
References: <113662@nixpkgs.nixlore.dev> <113662.rc578866396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113662#discussion_r579267655
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/podman/default.nix b/pkgs/applications/virtualization/podman/default.nix
> @@ -16,13 +16,13 @@
> [...]
> +  version = "3.0.1";
>  
>    src = fetchFromGitHub {
>      owner = "containers";
>      repo = "podman";
>      rev = "v${version}";
> -    sha256 = "1dsriw2vjzjaddxdhl3wbj2ppnsyi29f4bjwc8lzyz20wfwx4ay4";
> +    sha256 = "sha256-+z28Z0KvaJa32+eTGFsNX8g/WVd3BohKoBnNPU/kpWM=";

I was thinking of updating the nixpkgs-update bot code to make it start fixing this and sending a treewide PR.  Curious if there's a status update for the state of SRI hashes on discourse / github issue somewhere?  Obviously can wait if there's a reason, but it feels really ugly to have n+1 ways of doing things in the meantime!
