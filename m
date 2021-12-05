From: "autc04" <autc04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix Shell returns arm64 processor architecture on M1 Mac
Date: Sun, 05 Dec 2021 20:50:55 +0000
Message-ID: <147914.c986297967@nixpkgs.nixlore.dev>
In-Reply-To: <147914@nixpkgs.nixlore.dev>
References: <147914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147914#issuecomment-986297967
X-GitHub-Login: autc04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, this is a difference between GNU coreutils' `uname` and Apple's `uname`.
