From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc12: fix building foreign toolchain on aarch64-darwin
Date: Sun, 19 Feb 2023 15:09:44 +0000
Message-ID: <217058.c1436013540@nixpkgs.nixlore.dev>
In-Reply-To: <217058@nixpkgs.nixlore.dev>
References: <217058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217058#issuecomment-1436013540
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be best if you patch out that entire block from the Makefile to prevent things like this in the future, since the sandbox isn't enabled by default on Darwin.
