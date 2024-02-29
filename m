From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: disable unlock timeout with systemd
Date: Thu, 29 Feb 2024 22:32:25 +0000
Message-ID: <229318.c1972083267@nixpkgs.nixlore.dev>
In-Reply-To: <229318@nixpkgs.nixlore.dev>
References: <229318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229318#issuecomment-1972083267
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc Yea, IMO the issue there is moreso that our default is to unlock for all datasets :/ I wish that had never been the default and we had always required you to be explicit. I suppose an alternative that would be *close enough* to backward compatible would be to only unlock datasets in `fileSystems` by default.
