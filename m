From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.16.0 -> 0.23.0
Date: Thu, 19 May 2022 08:37:57 +0000
Message-ID: <157129.c1131407339@nixpkgs.nixlore.dev>
In-Reply-To: <157129@nixpkgs.nixlore.dev>
References: <157129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157129#issuecomment-1131407339
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @muscaln https://github.com/NixOS/nixpkgs/pull/157129/checks?check_run_id=6502744314 Anything you can do about this? I think brew may need to be included?



Makefile uses `brew` to figure out where LLVM is installed which is pointless for us. Removed that code with Makefile patch.
