From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plasma5: default runUsingSystemd to on
Date: Sun, 14 Aug 2022 11:49:33 +0000
Message-ID: <184163.c1214351167@nixpkgs.nixlore.dev>
In-Reply-To: <184163@nixpkgs.nixlore.dev>
References: <184163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184163#issuecomment-1214351167
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The correct way to do that now would be to just mask out the kwin service and add a new one to start i3.
