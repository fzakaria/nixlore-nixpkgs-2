From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MPV convert script is broken
Date: Tue, 23 Feb 2021 12:18:12 +0000
Message-ID: <113202.c784160637@nixpkgs.nixlore.dev>
In-Reply-To: <113202@nixpkgs.nixlore.dev>
References: <113202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113202#issuecomment-784160637
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the upstream gist hasn't been updated to reflect the breakage and we need to update [this patch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/video/mpv/scripts/convert.patch) to fix the upstream changes.
