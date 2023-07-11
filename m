From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tpm2: fix unconfigured fapi-config.json
Date: Tue, 11 Jul 2023 02:55:42 +0000
Message-ID: <240800.c1630027844@nixpkgs.nixlore.dev>
In-Reply-To: <240800@nixpkgs.nixlore.dev>
References: <240800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240800#issuecomment-1630027844
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, of course it does... that's fairly pointless in the case of tpm2-tss, so I'd say changing the package would be better. Probably won't need a patch, though, these things can usually be set by a make flag.
