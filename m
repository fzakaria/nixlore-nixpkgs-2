From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fritzing: 0.9.3b -> 0.9.4
Date: Thu, 24 Sep 2020 12:13:32 +0000
Message-ID: <98381.rc494264522@nixpkgs.nixlore.dev>
In-Reply-To: <98381.rc494204994@nixpkgs.nixlore.dev>
References: <98381@nixpkgs.nixlore.dev> <98381.rc494204994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98381#discussion_r494264522
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/fritzing/default.nix b/pkgs/applications/science/electronics/fritzing/default.nix
> @@ -1,41 +1,75 @@
> [...]
> -  parts = fetchFromGitHub {
> -    owner = "fritzing";
> -    repo = "fritzing-parts";
> -    rev = version;
> -    sha256 = "1d2v8k7p176j0lczx4vx9n9gbg3vw09n2c4b6w0wj5wqmifywhc1";
> +  parts = fetchgit {
> +    url = "https://github.com/fritzing/fritzing-parts.git";
> +    branchName = "master";

But I think `develop` might have broken part descriptions. `master` is basically guaranteed to be stable/working.
