From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esdm: init at 0.6.0
Date: Tue, 20 Jun 2023 17:16:55 +0000
Message-ID: <238777.rc1235572355@nixpkgs.nixlore.dev>
In-Reply-To: <238777.patch.4d06b4373c62@nixpkgs.nixlore.dev>
References: <238777@nixpkgs.nixlore.dev> <238777.patch.4d06b4373c62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238777#discussion_r1235572355
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -12150,6 +12150,12 @@
>      githubId = 75299;
>      name = "Malcolm Matalka";
>    };
> +  orichter = {

Adding yourself as a maintainer should be performed in a separate commit. See: https://nixos.org/manual/nixpkgs/stable/#var-meta-maintainers
It would be nice if @thillux can do it in a separate commit performed by himself (it can stay in this PR though) too.
