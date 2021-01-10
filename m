From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: check config file syntax at build time
Date: Sun, 10 Jan 2021 21:31:17 +0000
Message-ID: <92929.c757547298@nixpkgs.nixlore.dev>
In-Reply-To: <92929@nixpkgs.nixlore.dev>
References: <92929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92929#issuecomment-757547298
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also agree that there is probably no good solution for cross, this is why this PR disables it for cross altogether. But for the easy-case (non-cross) I think checking the configuration file is a net plus.
