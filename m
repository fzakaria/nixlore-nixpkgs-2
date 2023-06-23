From: "zopieux" <zopieux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-screenshot: init at 2023-07-02
Date: Fri, 23 Jun 2023 17:42:04 +0000
Message-ID: <235651.rc1240104682@nixpkgs.nixlore.dev>
In-Reply-To: <235651.rc1237624421@nixpkgs.nixlore.dev>
References: <235651@nixpkgs.nixlore.dev> <235651.rc1237624421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235651#discussion_r1240104682
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi-screenshot/deps.patch b/pkgs/applications/misc/rofi-screenshot/deps.patch
> @@ -0,0 +1,42 @@
> +diff --git a/rofi-screenshot b/rofi-screenshot

Well, it's unnecessary runtime checks. But sure, reverted.
