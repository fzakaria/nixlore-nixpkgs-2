From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ricochet-refresh: init at 3.0.10
Date: Sun, 11 Jul 2021 20:53:56 +0000
Message-ID: <128440.rc667534219@nixpkgs.nixlore.dev>
In-Reply-To: <128440.rc661049709@nixpkgs.nixlore.dev>
References: <128440@nixpkgs.nixlore.dev> <128440.rc661049709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128440#discussion_r667534219
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1370,6 +1370,12 @@
>      github = "bloomvdomino";
>      githubId = 33204710;
>    };
> +  blueprint-freespeech = {
> +    email = "ricochet@blueprintforfreespeech.net";
> +    github = "blueprint-freespeech";

Orgs are not supposed to be added to the maintainer-list.nix. Please create a team for them instead. maintainer-list.nix is for single accounts.
