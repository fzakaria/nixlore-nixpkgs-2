From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotatogram-desktop.tg_owt: unpin openssl_1_1
Date: Sun, 12 Nov 2023 12:34:58 +0000
Message-ID: <234359.c1807114128@nixpkgs.nixlore.dev>
In-Reply-To: <234359@nixpkgs.nixlore.dev>
References: <234359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234359#issuecomment-1807114128
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently examining the failure of kotatogram-desktop for ZHF, looks like this PR has broke build on x86_64-darwin with the following log: https://hydra.nixos.org/build/224147055/nixlog/5
