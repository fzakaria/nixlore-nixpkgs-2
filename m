From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] capstone: 4.0.2 -> 5.0.1
Date: Mon, 08 Apr 2024 07:46:36 +0000
Message-ID: <245527.c2042078321@nixpkgs.nixlore.dev>
In-Reply-To: <245527@nixpkgs.nixlore.dev>
References: <245527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245527#issuecomment-2042078321
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Mic92 Hmm capstone4 need setuptools (distutils) for py312+ Looks like it is ready 🤔

Saw your comment to late, but it already has setuptools. I think it actually uses some distutils package that was still part of python311 but is now removed in 3.12.
