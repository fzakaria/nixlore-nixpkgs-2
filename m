From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: remove unnecessary patch
Date: Sat, 01 May 2021 18:10:14 +0000
Message-ID: <120760.r649806806@nixpkgs.nixlore.dev>
In-Reply-To: <120760@nixpkgs.nixlore.dev>
References: <120760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120760#pullrequestreview-649806806
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*Seems* sensible to me, but I don't feel quite qualified to make the call.

The original introduction of this patch, 3e8344d334d42824ac3061a919ac15b19a1bf21d, seems to have quite some logic around Darwin. Might be good to test this on macOS as well before merging?
