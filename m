From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Faulty hashes in openjdk8 prevent build of bazel
Date: Tue, 26 Jan 2021 09:58:13 +0000
Message-ID: <106381.c767433377@nixpkgs.nixlore.dev>
In-Reply-To: <106381@nixpkgs.nixlore.dev>
References: <106381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106381#issuecomment-767433377
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we can use fetchzip so the contents of the zip file are hashed and stored in the nix store, rather than the specific compressed encoding of them?
