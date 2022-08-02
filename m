From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs: 2022-05 -> 2022-09
Date: Tue, 02 Aug 2022 14:25:34 +0000
Message-ID: <179396.rc935664508@nixpkgs.nixlore.dev>
In-Reply-To: <179396.rc935627729@nixpkgs.nixlore.dev>
References: <179396@nixpkgs.nixlore.dev> <179396.rc935627729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179396#discussion_r935664508
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-bcachefs-bio.c-fix.patch b/pkgs/os-specific/linux/kernel/linux-bcachefs-bio.c-fix.patch
> @@ -0,0 +1,75 @@
> +diff --git a/block/bio.c b/block/bio.c

Technically yes, but we get the same error we do if we do it without the patch.
This PR's patch on the right, fetched patch on the left with ``filterdiff -i``.

![Screenshot from 2022-08-02 09-23-50](https://user-images.githubusercontent.com/93990818/182398371-f1f99533-0d1e-4bf1-8fd7-94dddfe60645.png)
