From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icinga2: Init at 2.12.3
Date: Fri, 30 Apr 2021 13:33:35 +0000
Message-ID: <120924.rc623880856@nixpkgs.nixlore.dev>
In-Reply-To: <120924.patch.0253c5c241e9@nixpkgs.nixlore.dev>
References: <120924@nixpkgs.nixlore.dev> <120924.patch.0253c5c241e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120924#discussion_r623880856
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/icinga2/default.nix b/pkgs/servers/monitoring/icinga2/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +    owner = "icinga";
> +    repo = "icinga2";
> +    rev = "v${version}";
> +    sha256 = "0pq6ixv7d9bqys8qjxqq0jki3zncj8jdfavkp7qw125iyfjq48xk";
> +  };
> +
> +  patches = [
> +    ./remove-mkdir.patch

This patch seems to being doing more than removing an mkdir. It's also convention to add a comment explaining why a patch is needed.
