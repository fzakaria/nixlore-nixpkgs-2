From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkcord4: init at 0.0.6
Date: Tue, 08 Nov 2022 11:41:31 +0000
Message-ID: <200179.rc1016506524@nixpkgs.nixlore.dev>
In-Reply-To: <200179@nixpkgs.nixlore.dev>
References: <200179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200179#discussion_r1016506524
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gtkcord4/about.patch b/pkgs/applications/audio/gtkcord4/about.patch
> @@ -0,0 +1,9 @@
> +diff --git a/internal/gtkcord/window/about/about.go b/internal/gtkcord/window/about/about.go
> +deleted file mode 100644
> +index 6767b1e..0000000
> +--- b/internal/gtkcord/window/about/about.go

We can just rm this file in postPatch
