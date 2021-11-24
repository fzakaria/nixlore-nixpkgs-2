From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netdata: add configDir option
Date: Wed, 24 Nov 2021 11:05:02 +0000
Message-ID: <147248.c977769123@nixpkgs.nixlore.dev>
In-Reply-To: <147248@nixpkgs.nixlore.dev>
References: <147248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147248#issuecomment-977769123
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `netdata` service will write to this folder, then need to add parametr `serviceConfig.ReadWritePaths`.
