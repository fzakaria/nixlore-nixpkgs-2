From: "seam345" <seam345@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wrapGAppsHook fixes
Date: Thu, 20 Apr 2023 07:32:20 +0000
Message-ID: <227005.rc1172192608@nixpkgs.nixlore.dev>
In-Reply-To: <227005.rc1171778707@nixpkgs.nixlore.dev>
References: <227005@nixpkgs.nixlore.dev> <227005.rc1171778707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227005#discussion_r1172192608
X-GitHub-Login: seam345
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vlc/default.nix b/pkgs/applications/video/vlc/default.nix

Added in 769e70bd3e1 wasn't 100% where best to put it so put it above postFixup, happy to move it elsewhere if preferred.
