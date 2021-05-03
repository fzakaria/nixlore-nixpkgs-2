From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/radicale: add settings option
Date: Mon, 03 May 2021 14:47:54 +0000
Message-ID: <120440.c831309196@nixpkgs.nixlore.dev>
In-Reply-To: <120440@nixpkgs.nixlore.dev>
References: <120440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120440#issuecomment-831309196
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suggest the following: We remove the old package versions from Nixpkgs since keeping them gives a sense of them still being supported. In the NixOS service, we add an assertion that checks whether `package` is set by hand in case `system.stateVersion` is not recent enough.

Instead of an assertion, we might just want to use `lib.warn` and link to https://github.com/Kozea/Radicale/blob/3.0.6/NEWS.md#upgrade-checklist and https://radicale.org/2.1.html#documentation/migration-from-1xx-to-2xx.
