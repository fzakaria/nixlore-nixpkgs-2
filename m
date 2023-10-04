From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.nvidia.powerManagement.enable causing system suspend not to work
Date: Wed, 04 Oct 2023 06:19:17 +0000
Message-ID: <254614.c1746207619@nixpkgs.nixlore.dev>
In-Reply-To: <254614@nixpkgs.nixlore.dev>
References: <254614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254614#issuecomment-1746207619
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same issue, and it's keeping me from switching to Wayland permanently — I can confirm that suspend, sleep and hibernate work perfectly when I switch to X11 within the same user session, so it looks like it's definitely a Wayland + Nvidia issue. (Tested on a RTX 3060 Mobile)
