From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: 'xlibs' has been renamed to/replaced by 'xorg'
Date: Wed, 12 Oct 2022 22:05:38 +0000
Message-ID: <195725.c1276782329@nixpkgs.nixlore.dev>
In-Reply-To: <195725@nixpkgs.nixlore.dev>
References: <195725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195725#issuecomment-1276782329
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The alias has been converted to a throw so change all references of xlibs to xorg, if you dont know where they are then use the --show-trace option
