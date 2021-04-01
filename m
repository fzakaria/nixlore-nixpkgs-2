From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/testing-python: disable line length check
Date: Thu, 01 Apr 2021 16:06:14 +0000
Message-ID: <117219.c812010665@nixpkgs.nixlore.dev>
In-Reply-To: <117219@nixpkgs.nixlore.dev>
References: <117219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117219#issuecomment-812010665
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since disabling `black` altogether doesn't seem to reach consensus, I've updated this to set the line length limit to `INT32_MAX` which should even allow embedding files via string interpolation if necessary.
