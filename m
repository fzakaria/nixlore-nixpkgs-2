From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: use custom git
Date: Thu, 09 Nov 2023 17:49:52 +0000
Message-ID: <254217.rc1388371459@nixpkgs.nixlore.dev>
In-Reply-To: <254217.patch.79a9ef3f2630@nixpkgs.nixlore.dev>
References: <254217@nixpkgs.nixlore.dev> <254217.patch.79a9ef3f2630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254217#discussion_r1388371459
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix

- `systemd.services.gitlab-workhorse.path` is still pointing to `pkgs.git`
- `systemd.services.gitlab.path` is still pointing to `pkgs.git`
