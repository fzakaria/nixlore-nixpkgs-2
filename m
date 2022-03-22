From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipfs: improve how the commandline flags are generated
Date: Tue, 22 Mar 2022 07:17:00 +0000
Message-ID: <164846.c1074818029@nixpkgs.nixlore.dev>
In-Reply-To: <164846@nixpkgs.nixlore.dev>
References: <164846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164846#issuecomment-1074818029
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upon looking at the file history some more it seems that this *hasn't* been done in shell before. would still say escaping is, in general, a good idea, but it might also break existing configurations that rely on systemd interpolating extraFlags in the service ExecStart. :slightly_frowning_face: no idea how likely that is in practice, but is should probably be mentioned in the changelog anyway.
