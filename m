From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dendrite: set LimitNOFILE to 65535
Date: Sat, 16 Apr 2022 02:29:48 +0000
Message-ID: <167866.c1100512597@nixpkgs.nixlore.dev>
In-Reply-To: <167866@nixpkgs.nixlore.dev>
References: <167866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167866#issuecomment-1100512597
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a difference between 65k and unlimted in that the latter can exhaust system resources.
