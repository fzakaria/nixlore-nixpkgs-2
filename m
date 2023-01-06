From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: add aarch64-darwin and x86_64-darwin to platforms
Date: Fri, 06 Jan 2023 00:11:58 +0000
Message-ID: <209086.c1372958750@nixpkgs.nixlore.dev>
In-Reply-To: <209086@nixpkgs.nixlore.dev>
References: <209086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209086#issuecomment-1372958750
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is ugly as hell.

First, it adds a binary-only package as if it was the same thing as a pure source. 
Indeed, when I read the notification I thought "hey, they found some patch for building that pandemonium on Mac!". And what I found? A blob.

Second, it renames files without notice.

And third, I am far from being interested in keeping maintenance of a blob for a platform I have no access. Create something like `vlc-bin = callPackage ../applications/video/vlc/bin.nix {};` and put your vlc-mac on it.
