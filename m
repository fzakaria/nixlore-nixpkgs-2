From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove various packages from nativeBuildInputs
Date: Sun, 10 Apr 2022 17:07:56 +0000
Message-ID: <166605.c1094329081@nixpkgs.nixlore.dev>
In-Reply-To: <166605@nixpkgs.nixlore.dev>
References: <166605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166605#issuecomment-1094329081
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python` is very much a thing, pointing to python2 for legacy reasons. It's probably erroring out due to it being an alias.
