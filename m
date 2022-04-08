From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql: remove 10.x
Date: Fri, 08 Apr 2022 10:21:01 +0000
Message-ID: <167047.c1092709977@nixpkgs.nixlore.dev>
In-Reply-To: <167047@nixpkgs.nixlore.dev>
References: <167047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167047#issuecomment-1092709977
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMHO I would remove it for the 22.11 release, not for 22.05.

Fair enough, I just want to avoid shipping an unsupported release, like we did with postgres 9.6 in 21.11.

We can just add this to 22.11 blockers, so we don't forget about it and wait a few months.
