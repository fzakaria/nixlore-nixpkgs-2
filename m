From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: backport tpm fixes
Date: Mon, 20 Feb 2023 00:27:35 +0000
Message-ID: <214383.c1436147874@nixpkgs.nixlore.dev>
In-Reply-To: <214383@nixpkgs.nixlore.dev>
References: <214383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214383#issuecomment-1436147874
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I created a new NixOS test `systemd-credentials-tpm2`.
PRs:
* #217254 (against `release-22.11`): fails (as expected) with "TPM2 driver name 'device' not valid, refusing"
* #217255 (against `master`): succeeds

Not sure if it makes sense to actually backport the test to stable, but I created the PR anyway so anyone can test it easily.
