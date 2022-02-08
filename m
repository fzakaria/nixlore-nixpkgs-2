From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lvm2: 2.03.14 -> 2.03.15
Date: Tue, 08 Feb 2022 17:39:31 +0000
Message-ID: <158608.c1032884067@nixpkgs.nixlore.dev>
In-Reply-To: <158608@nixpkgs.nixlore.dev>
References: <158608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158608#issuecomment-1032884067
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would say so, yes. upstream has been changing things around, when it comes to how device activation works, but I don't think this should break any usecases.
Even if it does, they just stopped supporting (and dropped the code for) the systemd generator thing iirc, so we can't really do anything about it.
