From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixUnstable: pre20201205_a5d85d0 -> pre20210219_548437c
Date: Wed, 03 Feb 2021 06:41:10 +0000
Message-ID: <109309.c772274500@nixpkgs.nixlore.dev>
In-Reply-To: <109309@nixpkgs.nixlore.dev>
References: <109309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109309#issuecomment-772274500
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

reverted the gcc9 change, because it's no longer relevant, may also fix the darwin build

added the related flake inputs changes which I cared about and attempted to open this PR in the first place

@SuperSandro2000 do you mind doing a darwin review?
