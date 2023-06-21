From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-screenshot: init at 2023-07-02
Date: Wed, 21 Jun 2023 20:08:39 +0000
Message-ID: <235651.rc1237624421@nixpkgs.nixlore.dev>
In-Reply-To: <235651.r1491746674@nixpkgs.nixlore.dev>
References: <235651@nixpkgs.nixlore.dev> <235651.r1491746674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235651#discussion_r1237624421
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi-screenshot/deps.patch b/pkgs/applications/misc/rofi-screenshot/deps.patch
> @@ -0,0 +1,42 @@
> +diff --git a/rofi-screenshot b/rofi-screenshot

Any reason why this patch should be shipped? It looks like something that will often be the source of merge conflicts, and it's useful to check whether the derivation includes everything it needs in the wrapped $PATH.
