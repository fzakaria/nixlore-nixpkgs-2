From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nfsd: run rpc-statd as a normal user
Date: Thu, 10 Sep 2020 06:20:42 +0000
Message-ID: <96844.c690015233@nixpkgs.nixlore.dev>
In-Reply-To: <96844@nixpkgs.nixlore.dev>
References: <96844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96844#issuecomment-690015233
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This merge breaks a test #97582 (I checked a local revert).  Unless we have a fix very soon (say, today), I suggest to revert it until the issue is resolved.
