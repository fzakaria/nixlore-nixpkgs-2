From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unifi does not start in NixOS 23.05
Date: Sat, 10 Jun 2023 17:24:21 +0000
Message-ID: <236293.c1585744827@nixpkgs.nixlore.dev>
In-Reply-To: <236293@nixpkgs.nixlore.dev>
References: <236293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236293#issuecomment-1585744827
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems that unifi needs to be upgrade piecemeal to the new mongodb version in at least some instances, starting at the version used previously. this may require temporarily pulling mongodb from older releases, cf https://github.com/NixOS/nixpkgs/pull/207382#issuecomment-1371303817
