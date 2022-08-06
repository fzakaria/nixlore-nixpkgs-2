From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hysteria: init at 1.1.0
Date: Sat, 06 Aug 2022 12:56:36 +0000
Message-ID: <184591.rc939525700@nixpkgs.nixlore.dev>
In-Reply-To: <184591.patch.fd6eedeb0427@nixpkgs.nixlore.dev>
References: <184591@nixpkgs.nixlore.dev> <184591.patch.fd6eedeb0427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184591#discussion_r939525700
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -9633,6 +9633,12 @@
>      githubId = 1237862;
>      name = "Ollie Bunting";
>    };
> +  oluceps = {

Please extract this change to a separate commit, see #182036 for an example.
