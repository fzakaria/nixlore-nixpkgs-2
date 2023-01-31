From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Tue, 31 Jan 2023 22:26:38 +0000
Message-ID: <209870.c1411153002@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1411153002
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if cutting out mallinfo2 is justified. According to trofi's blog posts that is a symptom of the header order being messed up and is the reason the now-reverted `--sysroot` hack was proposed.

Does everything build properly? Have we correctly avoided the bootstrap reference?
