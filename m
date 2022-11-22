From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uucp, autojump: fix cross compilation
Date: Tue, 22 Nov 2022 14:29:40 +0000
Message-ID: <201744.c1323765286@nixpkgs.nixlore.dev>
In-Reply-To: <201744@nixpkgs.nixlore.dev>
References: <201744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201744#issuecomment-1323765286
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Autojump uses python at runtime, so moving it to nativeBuildInputs breaks it if there is no python in the PATH (which is the case on my system).
