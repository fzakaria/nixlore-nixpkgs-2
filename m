From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.file-roller: 3.38.0 -> 3.38.1
Date: Mon, 26 Apr 2021 13:27:37 +0000
Message-ID: <119402.c826835037@nixpkgs.nixlore.dev>
In-Reply-To: <119402@nixpkgs.nixlore.dev>
References: <119402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119402#issuecomment-826835037
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fr-archive-libarchive.c in GNOME file-roller through 3.38.0, as used by GNOME Shell and other software, allows Directory Traversal during extraction because it lacks a check of whether a file's parent is a symlink in certain complex situations. NOTE: this issue exists because of an incomplete fix for CVE-2020-11736. 

What do you propose about fixing release-20.09?
