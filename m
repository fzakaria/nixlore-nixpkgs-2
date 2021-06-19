From: "leotaku" <leotaku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netdata: Disable PrivateTmp setting for Netdata service
Date: Sat, 19 Jun 2021 07:56:50 +0000
Message-ID: <127382.c864372373@nixpkgs.nixlore.dev>
In-Reply-To: <127382@nixpkgs.nixlore.dev>
References: <127382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127382#issuecomment-864372373
X-GitHub-Login: leotaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse The socket path is currently hard-coded in the upstream Netdata project. So while it's might not be supposed to be in `/tmp` from a FHS standpoint, it's definitely supposed to be there when talking about Netdata.

https://github.com/netdata/netdata/blob/d2030d0241ec30a372c84656ff6a7bc3fe0c9e81/daemon/commands.h#L9
