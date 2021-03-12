From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for Qt/KDE issues on 20.09
Date: Fri, 12 Mar 2021 23:03:30 +0000
Message-ID: <102340.c797804341@nixpkgs.nixlore.dev>
In-Reply-To: <102340@nixpkgs.nixlore.dev>
References: <102340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102340#issuecomment-797804341
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if there is someone else experiencing the same issue. (#97157 )

The buttons and scrollbars doesn't render properly, and the input methods doesn't work after updating.

This issue occurs to the then-unstable 20.09 NixOS installation on my ACER Aspire E 15 laptop on around Sep. 1-5, 2020.

I tried the 20.09 KDE Live image today, and it works well. But the same problem still occurs when trying to install from the flake input
`inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-20.09"`.
