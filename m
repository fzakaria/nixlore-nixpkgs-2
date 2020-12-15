From: "boxofrox" <boxofrox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-container: fix `nixpkgs` container options being ignored
Date: Tue, 15 Dec 2020 00:28:09 +0000
Message-ID: <106767.c744881623@nixpkgs.nixlore.dev>
In-Reply-To: <106767@nixpkgs.nixlore.dev>
References: <106767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106767#issuecomment-744881623
X-GitHub-Login: boxofrox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I must confess, I use NixOS recreationally since 17.09, and I'm lost as to what there difference between `containers.<name>.nixpkgs.*` and `containers.<name>.pkgs` is supposed to be.  It sounds to me from this conversation, that if, for example, I want to run a container that uses 19.09 packages, exclusively, on a 20.09 host, I would originally use `containers.<name>.nixpkgs.pkgs` to `import "path/to/19.09/nixpkgs" {}`, and the new `containers.<name>.pkgs` (or `.nixpkgs`) is a replacement that would use a `path` instead of an `import`?

I'm certainly eager to see this (any) PR merged to address the issue preventing overlays from working inside containers so I can upgrade my last server.  But I'm happy to wait for the confusion to be sorted.
