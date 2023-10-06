From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.mypy-boto3-*: 1.2x.x -> 1.33.0, python311Packages.botocore-stubs: 1.33.0 -> 1.33.8
Date: Fri, 06 Oct 2023 08:03:23 +0000
Message-ID: <259342.c1750157258@nixpkgs.nixlore.dev>
In-Reply-To: <259342@nixpkgs.nixlore.dev>
References: <259342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259342#issuecomment-1750157258
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mbalatsko, looks like that `nix-update` is struggling. Various other packages getting a release bump. Should we start to think about a way to run the updates via `passthru` and a custom update script?
