From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libreoffice: add update script and 7.2.5 -> 7.3.3
Date: Wed, 25 May 2022 19:37:52 +0000
Message-ID: <174578.rc882045230@nixpkgs.nixlore.dev>
In-Reply-To: <174578.rc882013709@nixpkgs.nixlore.dev>
References: <174578@nixpkgs.nixlore.dev> <174578.rc882013709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174578#discussion_r882045230
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/darwin/update-test.nix b/pkgs/applications/office/libreoffice/darwin/update-test.nix
> @@ -0,0 +1,47 @@
> +# run the tests with nixt <absolutePath to parent dir> -v

I added an integration test for the website to solve the false sense of security issue.
