From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/zfs: still pulls in zfsStable when enableUnstable
Date: Mon, 11 Jan 2021 16:47:15 +0000
Message-ID: <109001.c758079259@nixpkgs.nixlore.dev>
In-Reply-To: <109001@nixpkgs.nixlore.dev>
References: <109001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109001#issuecomment-758079259
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some packages we could remove the zfs dependency in the package and only add it at runtime.
