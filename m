From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc_unpacker: init at b9843a1
Date: Thu, 03 Sep 2020 19:19:41 +0000
Message-ID: <97028.rc483202170@nixpkgs.nixlore.dev>
In-Reply-To: <97028@nixpkgs.nixlore.dev>
References: <97028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97028#discussion_r483202170
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/arc_unpacker/install.cmake b/pkgs/tools/archivers/arc_unpacker/install.cmake
> @@ -0,0 +1,15 @@
> +include(GNUInstallDirs)

Should probably either upstream this, or simply use a custom `installPhase`.
