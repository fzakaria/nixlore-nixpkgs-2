From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libreoffice: add update script and 7.2.5 -> 7.3.3
Date: Fri, 27 May 2022 00:44:21 +0000
Message-ID: <174578.rc883188184@nixpkgs.nixlore.dev>
In-Reply-To: <174578.rc882013709@nixpkgs.nixlore.dev>
References: <174578@nixpkgs.nixlore.dev> <174578.rc882013709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174578#discussion_r883188184
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/darwin/update-test.nix b/pkgs/applications/office/libreoffice/darwin/update-test.nix
> @@ -0,0 +1,47 @@
> +# run the tests with nixt <absolutePath to parent dir> -v

Usually there are no updater tests because they can be out of date with every update and potentially break especially when parsing html. Best to subscribe to another update channel like RSS or github releases and make sure through that that nothing is missed.
