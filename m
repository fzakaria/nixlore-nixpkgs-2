From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pam: enable unlocking ZFS home dataset
Date: Sat, 29 Apr 2023 18:26:39 +0000
Message-ID: <228956.r1407013267@nixpkgs.nixlore.dev>
In-Reply-To: <228956@nixpkgs.nixlore.dev>
References: <228956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228956#pullrequestreview-1407013267
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please add a NixOS test, PAM modifications are quite dangerous, and we had breakages in the past due to them. I don't have enough time to review this manually in a reasonable timeframe, a NixOS test would make my review much easier (and the subsequent contribution process too).
