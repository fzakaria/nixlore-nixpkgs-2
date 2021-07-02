From: "davegallant" <davegallant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: awscli2: broken by recent upgrade of python3Packages.awscrt
Date: Fri, 02 Jul 2021 22:17:50 +0000
Message-ID: <128665.c873282405@nixpkgs.nixlore.dev>
In-Reply-To: <128665@nixpkgs.nixlore.dev>
References: <128665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128665#issuecomment-873282405
X-GitHub-Login: davegallant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be fixed now with https://github.com/NixOS/nixpkgs/pull/128273.

All of the version specifiers are now removed during the `substituteInPlace`, so it should just grab whatever python package nixpkgs has. Hopefully this reduces the amount of build failures going forward.
