From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5-packages.nix: consistently make all libraries with same qt5 version
Date: Wed, 04 Nov 2020 11:47:33 +0000
Message-ID: <102168.rc517287430@nixpkgs.nixlore.dev>
In-Reply-To: <102168.r523287115@nixpkgs.nixlore.dev>
References: <102168@nixpkgs.nixlore.dev> <102168.r523287115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102168#discussion_r517287430
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/qt-packages.nix b/pkgs/top-level/qt-packages.nix
> @@ -0,0 +1,171 @@
> +
> +# Qt libraries set.

This says the file is for Qt libraries, but it includes all of `plasma5` and `kdeApplications`. Why isn't this all Qt packages? I think that would be a better solution to the version-inconsistency problem.
