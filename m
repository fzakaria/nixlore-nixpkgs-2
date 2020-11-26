From: "poita66" <poita66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cura: 4.7.1 -> 4.8.0
Date: Thu, 26 Nov 2020 07:06:31 +0000
Message-ID: <103941.c734116640@nixpkgs.nixlore.dev>
In-Reply-To: <103941@nixpkgs.nixlore.dev>
References: <103941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103941#issuecomment-734116640
X-GitHub-Login: poita66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please prefix Python packages with `python3Packages.`.

Done

I attempted to figure out what was causing the seg fault, but I'm really out of my depth with this issue.
If I use nix-build and run the result, it works fine. However running it in the nix-review shell causes a seg fault as @nh2 showed.
I'm very confused.
