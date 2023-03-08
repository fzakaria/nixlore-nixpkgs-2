From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grapejuice can be broken by new wine versions
Date: Wed, 08 Mar 2023 18:19:39 +0000
Message-ID: <220062.c1460643758@nixpkgs.nixlore.dev>
In-Reply-To: <220062@nixpkgs.nixlore.dev>
References: <220062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220062#issuecomment-1460643758
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream should stop embedding a full path or if there's some valid reason for why they do it then maybe the could grab a new path from $PATH if the current one doesn't exist
