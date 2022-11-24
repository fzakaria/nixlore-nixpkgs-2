From: "deinferno" <deinferno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-workstation: 16.2.3 -> 17.0.0 and support macOS guests
Date: Thu, 24 Nov 2022 11:30:56 +0000
Message-ID: <200664.c1326324446@nixpkgs.nixlore.dev>
In-Reply-To: <200664@nixpkgs.nixlore.dev>
References: <200664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200664#issuecomment-1326324446
X-GitHub-Login: deinferno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cawilliamson Everything looks ok, i just found out that `if enableMacOSGuests then fetchurl else null` and `if enableMacOSGuests then fetchFromGitHub else null` works, please rollback to using it, sorry for changes pingpong.
