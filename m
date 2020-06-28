From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/smartd: add option for notifiction email sender
Date: Sun, 28 Jun 2020 00:09:35 +0000
Message-ID: <91432.c650652805@nixpkgs.nixlore.dev>
In-Reply-To: <91432@nixpkgs.nixlore.dev>
References: <91432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91432#issuecomment-650652805
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backporting doesn't really work that way. The BACK part of backporting menas it's already on master. If you just merged this into 20.03, it wouldn't be on master, and would hence be missing on 20.09. Therefore, you need to target master with this PR and backport it in a second PR after this one is merged.

Also, this is not really a backport-worthy change imo, since it introduces a new feature instead of fixing a bug or fixing a security vulnerability.
