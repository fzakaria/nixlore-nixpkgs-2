From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop 1.11.35 broken due to shader compilation issues
Date: Thu, 20 Jul 2023 13:04:43 +0000
Message-ID: <244486.c1643891445@nixpkgs.nixlore.dev>
In-Reply-To: <244486@nixpkgs.nixlore.dev>
References: <244486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244486#issuecomment-1643891445
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.11.35 was working before my rebuild today, so something has clearly regressed between f2406198ea0e4e37d4380d0e20336c575b8f8ef9 and faa1bc7353d7c0cbd92cb6bf25e794ee2e0b8282. I live on master/unstable.

I also noticed that the font size on my terminal is much smaller since the update.

I'm also on an RX 5700XT with amdgpu drivers, but on Sway.

cc @k900 for ideas
