From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] skhd: 0.3.5 -> 0.3.9
Date: Mon, 31 Jul 2023 20:36:39 +0000
Message-ID: <246285.c1659126585@nixpkgs.nixlore.dev>
In-Reply-To: <246285@nixpkgs.nixlore.dev>
References: <246285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246285#issuecomment-1659126585
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like the build on `x86_64-darwin` is failing. Could it be a missing `libiconv` in `nativeBuildInputs` ?

Spun up a `x86_64-darwin` vm and this is what I get. 

![image](https://github.com/NixOS/nixpkgs/assets/1778670/b5141a43-013c-41b4-8754-3e3df3c2b01c)
