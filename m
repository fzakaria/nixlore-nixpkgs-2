From: "zopieux" <zopieux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-screenshot: init at 2023-07-02
Date: Fri, 23 Jun 2023 17:50:03 +0000
Message-ID: <235651.rc1240113824@nixpkgs.nixlore.dev>
In-Reply-To: <235651.rc1237625392@nixpkgs.nixlore.dev>
References: <235651@nixpkgs.nixlore.dev> <235651.rc1237625392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235651#discussion_r1240113824
X-GitHub-Login: zopieux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi-screenshot/out-directory.patch b/pkgs/applications/misc/rofi-screenshot/out-directory.patch
> @@ -0,0 +1,16 @@
> +diff --git a/rofi-screenshot b/rofi-screenshot

Assuming upstream won't be responsive, is it OK to keep this patch as a remote github URL (to the upstream PR) then? Not being able to customize the output directory is a deal-breaker for me to merge this, and while not strictly NixOS-related, it's an important, retro-compatible tweak.
