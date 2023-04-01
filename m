From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mailutils
Date: Sat, 01 Apr 2023 02:14:37 +0000
Message-ID: <223967.c1492794992@nixpkgs.nixlore.dev>
In-Reply-To: <223967@nixpkgs.nixlore.dev>
References: <223967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223967#issuecomment-1492794992
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/cc @SFrijters

The test are failing since #220557
I think I'd opt for building mailutils with libxcrypt-legacy for compatibility, rather than disabling tests, but I'm not sure.
