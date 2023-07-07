From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: 0.19.0 -> 0.20.0
Date: Fri, 07 Jul 2023 17:17:07 +0000
Message-ID: <239389.c1625710659@nixpkgs.nixlore.dev>
In-Reply-To: <239389@nixpkgs.nixlore.dev>
References: <239389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239389#issuecomment-1625710659
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weston is the upstream default, so it's just what I tried. In fact, the `CompositorCommand` thing is only required to set the full path.

What should be sorted out though are the input method (without that, I got a full-screen virtual keyboard popping up, and a black screen upon dismissing that), as well as the keyboard layout problem.
