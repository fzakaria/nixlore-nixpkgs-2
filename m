From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python38: remove obsolete find_library patch
Date: Mon, 04 Jan 2021 23:43:46 +0000
Message-ID: <108430.c754291489@nixpkgs.nixlore.dev>
In-Reply-To: <108430@nixpkgs.nixlore.dev>
References: <108430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108430#issuecomment-754291489
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python38Packages.requests was built by ofborg. Seeing as all of python3Packages, including stdenv (through python3Minimal) is broken on staging, I'm going to merge
