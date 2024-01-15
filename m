From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygame: 2.2.0 -> 2.4.0
Date: Mon, 15 Jan 2024 18:18:21 +0000
Message-ID: <237941.c1892611609@nixpkgs.nixlore.dev>
In-Reply-To: <237941@nixpkgs.nixlore.dev>
References: <237941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237941#issuecomment-1892611609
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any reason to keep 2.4.0?

If the packages that use it, don't support 2.5. Can we all upgrade them to the newest version?



> distutils and buildconfig module not found

Distutils should only be an issue for python 3.12. Can we fix the other issue?

Also can we drop the old version of SDL2_image? That would be awesome.
