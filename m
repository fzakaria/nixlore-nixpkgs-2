From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wgautomesh: init at 0.1.0
Date: Thu, 30 Mar 2023 12:25:44 +0000
Message-ID: <223749.rc1153181336@nixpkgs.nixlore.dev>
In-Reply-To: <223749.patch.635b128ca3b5@nixpkgs.nixlore.dev>
References: <223749@nixpkgs.nixlore.dev> <223749.patch.635b128ca3b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223749#discussion_r1153181336
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -9068,6 +9068,12 @@
>      githubId = 2057309;
>      name = "Sergey Sofeychuk";
>    };
> +  lx = {
> +    email = "alex@adnab.me";
> +    github = "Alexis211";

`github` is optional, but if it is given, `githubId` is also needed.
