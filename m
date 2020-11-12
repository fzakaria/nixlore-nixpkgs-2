From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jellyfin: add some systemd security options
Date: Thu, 12 Nov 2020 13:05:25 +0000
Message-ID: <98176.c726065391@nixpkgs.nixlore.dev>
In-Reply-To: <98176@nixpkgs.nixlore.dev>
References: <98176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98176#issuecomment-726065391
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pure speculation here, but looking at the `Device creation failed: -5.` we might need the `rwm` permissions? If it is not that, we might need to do some more digging to see what kind of device ffmpeg tries to create
