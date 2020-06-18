From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/buildbot-master: support reporters, migrate away from status
Date: Thu, 18 Jun 2020 18:33:09 +0000
Message-ID: <91043.c646235870@nixpkgs.nixlore.dev>
In-Reply-To: <91043@nixpkgs.nixlore.dev>
References: <91043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91043#issuecomment-646235870
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that buildbot does not even build on master:
`ERROR: No matching distribution found for botocore<1.17.0,>=1.16.23 (from boto3==1.13.23)`
At least this is the error i get when running `nix-build nixos/tests/buildbot.nix`
