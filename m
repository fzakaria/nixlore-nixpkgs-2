From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Tuxedo Control Center
Date: Sat, 28 May 2022 11:16:37 +0000
Message-ID: <132206.c1140241034@nixpkgs.nixlore.dev>
In-Reply-To: <132206@nixpkgs.nixlore.dev>
References: <132206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132206#issuecomment-1140241034
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marvin (or anyone else interested in moving this forward :) )

> Any News on That? Any More help Required?

Upstream is very slow to update Electron. They basically update to versions that are already deprecated. If you have the skills to help with that, head over to: https://github.com/tuxedocomputers/tuxedo-control-center/issues/148

Updating the Nix expressions to TCC 1.1.4 has also been a challenge and I didn't have time to figure out the issues. 1.1.4 hits some node2nix issues, that i don't understand yet. If you want to take a shot, the update instructions are here: https://github.com/blitz/tuxedo-nixos/tree/master/nix/tuxedo-control-center
