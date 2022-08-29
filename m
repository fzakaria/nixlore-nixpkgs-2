From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacman: 5.2.2 -> 6.0.1
Date: Mon, 29 Aug 2022 14:49:53 +0000
Message-ID: <188038.c1230419579@nixpkgs.nixlore.dev>
In-Reply-To: <188038@nixpkgs.nixlore.dev>
References: <188038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188038#issuecomment-1230419579
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm really happy to see this package in a working state, but the amount of heavy ad-hoc replacement looks extremely fragile. Maybe refactoring them into a proper patch with placeholders to be replaced by `substituteAll` can make everything cleaner and easier to maintain.
