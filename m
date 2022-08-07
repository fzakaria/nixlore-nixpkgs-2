From: "ocfox" <ocfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lighthouse: init at 2.5.1
Date: Sun, 07 Aug 2022 08:36:44 +0000
Message-ID: <185503.rc939629925@nixpkgs.nixlore.dev>
In-Reply-To: <185503.patch.1a90e4391d84@nixpkgs.nixlore.dev>
References: <185503@nixpkgs.nixlore.dev> <185503.patch.1a90e4391d84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185503#discussion_r939629925
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -10298,6 +10298,16 @@
>      githubId = 178496;
>      name = "Philipp Middendorf";
>    };
> +  pmw = {

Please extract this change to a separate commit, see #182036 for an example.
