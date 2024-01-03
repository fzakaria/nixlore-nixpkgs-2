From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix multiple issues with lldb 15-17
Date: Wed, 03 Jan 2024 23:22:09 +0000
Message-ID: <252015.c1876101417@nixpkgs.nixlore.dev>
In-Reply-To: <252015@nixpkgs.nixlore.dev>
References: <252015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252015#issuecomment-1876101417
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've pushed an improved solution for the rpath problem. What remains to be done is testing the builds (which I've kicked off) and updating the patch for llvmPackages_git which ought not to be forgotten.

Tested in a nix shell, I can confirm that these patches work for lldb and all of its subcommands.
