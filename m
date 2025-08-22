From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git immediately dies on aarch64-darwin
Date: Fri, 22 Aug 2025 20:52:57 +0000
Message-ID: <208951.c3215629315@nixpkgs.nixlore.dev>
In-Reply-To: <208951@nixpkgs.nixlore.dev>
References: <208951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208951#issuecomment-3215629315
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chrisportela 

**Workaround** that worked for me: The pkg that's broken seems to be `pkgs.gitFull`, switching to just `pkgs.git` gave me a working `git`-binary again (so you don't have to rollback).
