From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nvidia: clean up and add dynamic boost
Date: Thu, 03 Aug 2023 12:57:03 +0000
Message-ID: <244060.c1663937770@nixpkgs.nixlore.dev>
In-Reply-To: <244060@nixpkgs.nixlore.dev>
References: <244060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244060#issuecomment-1663937770
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Other than the required version it looks good to me, although going through this has made me realize the nvidia package itself probably needs a rewrite at some point.

Most definitely, I was thinking of rewriting all of `services.xserver` and all the Wayland compositor modules. 

I'm trying to get to it before 22.11 is released
