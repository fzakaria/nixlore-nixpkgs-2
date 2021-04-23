From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker: fix systemd unit files
Date: Fri, 23 Apr 2021 03:31:59 +0000
Message-ID: <120019.c825361455@nixpkgs.nixlore.dev>
In-Reply-To: <120019@nixpkgs.nixlore.dev>
References: <120019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120019#issuecomment-825361455
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Open the Details link next to it.

I think what is happening is that on non linux Docker can't be evaluated because buildGoPackage is empty and does not goPackagePath.
