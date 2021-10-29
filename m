From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python39Packages.pyautogui: init at 0.9.53
Date: Fri, 29 Oct 2021 14:10:49 +0000
Message-ID: <142698.c954777021@nixpkgs.nixlore.dev>
In-Reply-To: <142698@nixpkgs.nixlore.dev>
References: <142698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142698#issuecomment-954777021
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > How do I deal with the fact that the import test only passes if I run in a GUI-enabled build environment?
> 
> Can we very easily mock it that the import passes? We only want to know if all packages are there, not if it actually works. For that we have tests.

Idk for real, the library expects to be in a graphical session on import time, I think I will just remove the import check from the derivation
