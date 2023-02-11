From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] graalvm*-ce: refactor, 22.3.0 -> 22.3.1
Date: Sat, 11 Feb 2023 13:08:32 +0000
Message-ID: <215583.c1426764203@nixpkgs.nixlore.dev>
In-Reply-To: <215583@nixpkgs.nixlore.dev>
References: <215583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215583#issuecomment-1426764203
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have written this update script in nix but since then I switched back to writing them in bash because it feels easier and more maintainable. So if you don't want to wait, feel free to start from scratch with bash because I would most likely do the same.

I restored the shell script before https://github.com/NixOS/nixpkgs/pull/166537 them, and just did a few changes to support the new code. It does not support a few of the most advanced features of the previous script (like support for dev versions), but I don't think we will need them for now.
