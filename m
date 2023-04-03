From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network_cmds: unconditionally exclude Unbound
Date: Mon, 03 Apr 2023 10:38:20 +0000
Message-ID: <224423.r1368763814@nixpkgs.nixlore.dev>
In-Reply-To: <224423@nixpkgs.nixlore.dev>
References: <224423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224423#pullrequestreview-1368763814
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

For the SDK bump I [patched it to depend on current OpenSSL 1.x](https://github.com/toonn/nixpkgs/commit/a14053a701344), I could bring those patches up to date probably but if nothing depends on it anyway, I'm in favor of dropping it.

Reviewed-by: toonn <toonn@users.noreply.github.com>
