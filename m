From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photon-rss: init at unstable-2022-01-11
Date: Tue, 11 Jan 2022 19:52:34 +0000
Message-ID: <154641.rc782479080@nixpkgs.nixlore.dev>
In-Reply-To: <154641.patch.9ca2dc072cae@nixpkgs.nixlore.dev>
References: <154641@nixpkgs.nixlore.dev> <154641.patch.9ca2dc072cae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154641#discussion_r782479080
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/photon/default.nix b/pkgs/applications/networking/feedreaders/photon/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  pname = "photon";
> +  version = "unstable-2022-01-11";
> +
> +  src = fetchgit {
> +    url = "https://git.sr.ht/~ghost08/photon";
> +    rev = "5d1f7dd8d0d526096886b03c7bc0ef56cbdd6d79";
> +    sha256 = "sha256-2RSGLWfthcChd5YhDSBfLSch6wuTUv1Sh1f7flgzQwc=";
> +  };

Use fetchFromSourcehut instead
