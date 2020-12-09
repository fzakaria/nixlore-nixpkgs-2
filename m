From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_zen: 5.9.12 -> 5.9.13
Date: Wed, 09 Dec 2020 14:42:06 +0000
Message-ID: <106349.c741815767@nixpkgs.nixlore.dev>
In-Reply-To: <106349@nixpkgs.nixlore.dev>
References: <106349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106349#issuecomment-741815767
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those modules are broken on any 5.9 kernel and, in most cases, even earlier versions; we just slacked marking them as such during upgrades.

@jonringer and I have marked most of them on 20.09 https://github.com/NixOS/nixpkgs/pull/102209 but I haven't gotten around to doing the same on master because finding out what's broken and what isn't is a fairly tedious manual process and I wanted to automate detection of wrongly marked modules (both ways).
