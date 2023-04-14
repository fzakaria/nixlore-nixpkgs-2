From: "tlaurion" <tlaurion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bring gnat6 back
Date: Fri, 14 Apr 2023 14:01:08 +0000
Message-ID: <225191.c1508576248@nixpkgs.nixlore.dev>
In-Reply-To: <225191@nixpkgs.nixlore.dev>
References: <225191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225191#issuecomment-1508576248
X-GitHub-Login: tlaurion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @amjoseph-nixpkgs as he seems involved in those shenigans :>.

@RaitoBezarius ownerboot is the counterexample : that project dodges the need for gnat since "ownable platforms" provide either native graphic initialization or can have libgfxinit disabled completely and have the Linux kernel (linuxboot) do the graphic init through Linux kernel drivers altogether. But for coreboot, more generally, it is not advised to just dismiss gnat as a requirement to build ROMs.
