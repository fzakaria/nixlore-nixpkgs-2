From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: add tryEmptyPassphrase option
Date: Fri, 03 Feb 2023 21:26:21 +0000
Message-ID: <176828.r1283739644@nixpkgs.nixlore.dev>
In-Reply-To: <176828@nixpkgs.nixlore.dev>
References: <176828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176828#pullrequestreview-1283739644
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> One thing that wasn't clean was handling what to do if the key file was missing so I added the extra else block [here](https://github.com/NixOS/nixpkgs/pull/176828/files#diff-0e36ad76d4195902c9910dea27b7bcfcf390a5af1c811c920a11dea6db668429R240)

Hm? The else block was where the password fallback was already happening. You've *added* a new password fallback code path when the key file fails.
