From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: fix cross
Date: Thu, 16 Feb 2023 08:54:41 +0000
Message-ID: <216596.c1432730374@nixpkgs.nixlore.dev>
In-Reply-To: <216596@nixpkgs.nixlore.dev>
References: <216596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216596#issuecomment-1432730374
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It opens a subshell to avoid polluting the environment of subsequent build commands.
