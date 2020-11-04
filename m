From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt5-packages.nix: consistently make all libraries with same qt5 version
Date: Wed, 04 Nov 2020 12:02:33 +0000
Message-ID: <102168.rc517295139@nixpkgs.nixlore.dev>
In-Reply-To: <102168.rc517287430@nixpkgs.nixlore.dev>
References: <102168@nixpkgs.nixlore.dev> <102168.rc517287430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102168#discussion_r517295139
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/qt-packages.nix b/pkgs/top-level/qt-packages.nix
> @@ -0,0 +1,171 @@
> +
> +# Qt libraries set.

I am not sure whether we should use it only for libraries, or also applications. When I created this I aimed for libraries only.

The issue we have here seems similar to Python, however, somewhat simpler because we do not have to deal with various versions of libraries other than the versions of Qt. This is the reason Python applications are outside of `python-packages.nix`, so you can use different versions. But with Qt I *think* we do not need it, so then we can indeed put both applications and libraries in the same file.
