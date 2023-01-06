From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arm-trusted-firmware: fails to build
Date: Fri, 06 Jan 2023 23:33:04 +0000
Message-ID: <209392.c1374255138@nixpkgs.nixlore.dev>
In-Reply-To: <209392@nixpkgs.nixlore.dev>
References: <209392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209392#issuecomment-1374255138
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/204562 will fix this. Apparently `sptool` was already removed in 2.7 and I didn't test `armTrustedFirmwareTools` when updating.
