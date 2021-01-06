From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dsniff: unbreak the build
Date: Wed, 06 Jan 2021 22:05:43 +0000
Message-ID: <108591.c755741937@nixpkgs.nixlore.dev>
In-Reply-To: <108591@nixpkgs.nixlore.dev>
References: <108591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108591#issuecomment-755741937
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

all of aarch64 compiles with gcc9 https://github.com/NixOS/nixpkgs/pull/108200  so it's hardly a problem. And using gcc9 allows us to keep more hardening (-D_FORTIFY_SOURCE).
