From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5-packages.nix: consistently make all libraries with same qt5 version
Date: Wed, 04 Nov 2020 15:17:38 +0000
Message-ID: <102168.rc517419512@nixpkgs.nixlore.dev>
In-Reply-To: <102168.rc517287430@nixpkgs.nixlore.dev>
References: <102168@nixpkgs.nixlore.dev> <102168.rc517287430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102168#discussion_r517419512
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/qt-packages.nix b/pkgs/top-level/qt-packages.nix
> @@ -0,0 +1,171 @@
> +
> +# Qt libraries set.

The distinction between an application and a library can't be guaranteed to be clear for ever. In #101369 I learned that some "applications" from `kdeApplications` were used as inputs to other. Hence I support the idea to put all qt applications there (docs should be updated as well).
