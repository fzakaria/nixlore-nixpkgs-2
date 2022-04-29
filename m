From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scipy doesn't build on Darwin
Date: Fri, 29 Apr 2022 13:21:47 +0000
Message-ID: <170143.c1113304402@nixpkgs.nixlore.dev>
In-Reply-To: <170143@nixpkgs.nixlore.dev>
References: <170143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170143#issuecomment-1113304402
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this be due to the file descriptor leak bug in nix ?
https://github.com/NixOS/nix/issues/4046
This would explain why it fails to build for some users but not for others. I believe the bug was fixed in nix 2.8.
