From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-bridge: 2.3.0 -> 3.0.18
Date: Wed, 15 Mar 2023 10:10:00 +0000
Message-ID: <218025.c1469719407@nixpkgs.nixlore.dev>
In-Reply-To: <218025@nixpkgs.nixlore.dev>
References: <218025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218025#issuecomment-1469719407
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`bridge` executable is also a part of `iproute2` package, which (I think) is always installed on any modern linux system. So probably keeping it under `protonmail-bridge` name would've been better.
