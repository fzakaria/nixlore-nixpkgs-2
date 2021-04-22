From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop from nixos-unstable can't open links
Date: Thu, 22 Apr 2021 16:41:28 +0000
Message-ID: <120228.c825004487@nixpkgs.nixlore.dev>
In-Reply-To: <120228@nixpkgs.nixlore.dev>
References: <120228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120228#issuecomment-825004487
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try literally `gio open "$1"`? Maybe that's the problem although it would be weird.
