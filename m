From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hip: fix cmake installation directories
Date: Thu, 27 Oct 2022 08:03:46 +0000
Message-ID: <197838.c1293144785@nixpkgs.nixlore.dev>
In-Reply-To: <197838@nixpkgs.nixlore.dev>
References: <197838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197838#issuecomment-1293144785
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only real change is making sure the symlinks in ${hip}/hip correctly point to their corresponding directories in the root folder.
In other words, it's _probably_ fine. It does work I know for sure with my other PRs using hip.
