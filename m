From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't clobber useArray and type in {prepend,append}ToVar
Date: Wed, 18 Jan 2023 10:00:18 +0000
Message-ID: <211323.c1386784693@nixpkgs.nixlore.dev>
In-Reply-To: <211323@nixpkgs.nixlore.dev>
References: <211323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211323#issuecomment-1386784693
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested by building with `nix-build -A tests.stdenv -A hello -A bundix -A vagrant`, which all built ok.
