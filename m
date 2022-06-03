From: "cwyc" <cwyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gdk-pixbuf: multiple module files
Date: Fri, 03 Jun 2022 22:25:14 +0000
Message-ID: <153275.rc889394138@nixpkgs.nixlore.dev>
In-Reply-To: <153275.rc882109983@nixpkgs.nixlore.dev>
References: <153275@nixpkgs.nixlore.dev> <153275.rc882109983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153275#discussion_r889394138
X-GitHub-Login: cwyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdk-pixbuf/setup-hook.sh b/pkgs/development/libraries/gdk-pixbuf/setup-hook.sh
> @@ -1,17 +0,0 @@
> -findGdkPixbufLoaders() {

Also, would not being able to control order be an issue?
