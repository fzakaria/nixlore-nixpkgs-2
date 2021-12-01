From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passky-desktop: init at 5.0.0
Date: Wed, 01 Dec 2021 15:41:16 +0000
Message-ID: <148161.rc760308397@nixpkgs.nixlore.dev>
In-Reply-To: <148161.patch.f1871f04f398@nixpkgs.nixlore.dev>
References: <148161@nixpkgs.nixlore.dev> <148161.patch.f1871f04f398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148161#discussion_r760308397
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -417,6 +417,16 @@
>      github = "akho";
>      githubId = 104951;
>    };
> +  akkesm = {

Adding yourself as a maintainer is preferred to be a separate commit.
Something like, `maintainers: add akkesm`. Then apply the passky-desktop commit.
