From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpdscheduler: init at 1.0.0, nixos/mpdscheduler: init
Date: Tue, 01 Sep 2020 10:30:37 +0000
Message-ID: <96838.rc481038762@nixpkgs.nixlore.dev>
In-Reply-To: <96838.rc480359294@nixpkgs.nixlore.dev>
References: <96838@nixpkgs.nixlore.dev> <96838.rc480359294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96838#discussion_r481038762
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -110,6 +110,12 @@
>      githubId = 1174810;
>      name = "Nikolay Amiantov";
>    };
> +  aberDerBart = {

I'm not sure if this is documented in the nixpkgs manual or not but a separate commit is the preferred way. Sometimes reviewers miss this or just don't know. Always hard to enforce uniformity on a large project like this... but we try.
