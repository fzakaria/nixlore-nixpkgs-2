From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] texlive_latest: init at 2023.20230606
Date: Sun, 11 Jun 2023 19:34:29 +0000
Message-ID: <236382.rc1225909045@nixpkgs.nixlore.dev>
In-Reply-To: <236382.patch.5506618237a6@nixpkgs.nixlore.dev>
References: <236382@nixpkgs.nixlore.dev> <236382.patch.5506618237a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236382#discussion_r1225909045
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix

How hard would it be to have `bin.nix` as before, and an extra `bin-latest.nix` with overrides only? Which I believe would be the more nixpkgs-y way of providing two versions.

Alternatively, `bin-latest.nix` could be a straight copy of `bin.nix`, which would become the new `bin.nix` once it becomes frozen.
