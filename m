From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mastodon: 3.5.3 -> 4.0.2
Date: Tue, 15 Nov 2022 10:59:16 +0000
Message-ID: <199869.c1315142845@nixpkgs.nixlore.dev>
In-Reply-To: <199869@nixpkgs.nixlore.dev>
References: <199869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199869#issuecomment-1315142845
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that only the integration test aarch64-linux fails because of dependency `step-ca-0.23.0`. That's weird, because it successfully built on hydra: https://hydra.nixos.org/build/198762711#tabs-details Let's try again.

@ofborg build mastodon
