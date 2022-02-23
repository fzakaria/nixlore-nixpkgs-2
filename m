From: "bikallem" <bikallem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to increate ulimit nofile when using systemd
Date: Wed, 23 Feb 2022 09:51:07 +0000
Message-ID: <159964.c1048608215@nixpkgs.nixlore.dev>
In-Reply-To: <159964@nixpkgs.nixlore.dev>
References: <159964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159964#issuecomment-1048608215
X-GitHub-Login: bikallem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The temporary workaround that I found was to use `sudo` for the command that wants to open more file handles than the allocated limit.
