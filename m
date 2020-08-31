From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update/android studio beta
Date: Mon, 31 Aug 2020 22:19:30 +0000
Message-ID: <96874.c684072469@nixpkgs.nixlore.dev>
In-Reply-To: <96874@nixpkgs.nixlore.dev>
References: <96874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96874#issuecomment-684072469
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This replaces the beta package maintainer with me. As requested by galagora in #96573.

Build was tested by building a small application and running in the emulator.

I used a base64 sha256 in this commit, because I am using nix flakes and that is what it outputs.
I saw https://github.com/NixOS/nix/issues/3786 which refers to #89476, which if I interpret correctly allows base64 sha256 hashes in nixpkgs master now.
