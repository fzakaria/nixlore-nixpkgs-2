From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] inspircd: init at 3.9.0
Date: Sat, 20 Mar 2021 23:12:30 +0000
Message-ID: <117073.rc598175078@nixpkgs.nixlore.dev>
In-Reply-To: <117073.patch.19225b869015@nixpkgs.nixlore.dev>
References: <117073@nixpkgs.nixlore.dev> <117073.patch.19225b869015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117073#discussion_r598175078
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/irc/inspircd/default.nix b/pkgs/servers/irc/inspircd/default.nix
> @@ -0,0 +1,192 @@
> +let
> +  # instead of inventing a license compatibility
> +  # predicate, let's just whitelist licenses known
> +  # to be compatible which are used by actual libcs
> +  # in nixpkgs

this comment as the first thing is kinda confusing, maybe add a comment above that about why it’s necessary in the first place.
