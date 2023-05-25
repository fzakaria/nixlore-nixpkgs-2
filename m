From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.gtk4-desktop-icons-ng-ding: add patches to make it work
Date: Thu, 25 May 2023 11:08:18 +0000
Message-ID: <233903.c1562715721@nixpkgs.nixlore.dev>
In-Reply-To: <233903@nixpkgs.nixlore.dev>
References: <233903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233903#issuecomment-1562715721
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does this extension handle the cases where both nautilus and nemo (or none) are installed?

Looking at the patch, there is `useNemo` preference key.



> The reason I ask, is that currently installing this extension makes your system depend on both natulius and nemo, regardless of whether you are on cinnamon or gnome. […] I also don't know how to best resolve this, but maybe replacing the absolute paths by a run-time PATH lookup would be a good idea here?

I think that is reasonable. As OP points out either of those should be on `PATH` in GNOME.
