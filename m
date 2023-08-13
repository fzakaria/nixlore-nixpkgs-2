From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veilid: init at 0.1.7
Date: Sun, 13 Aug 2023 02:35:19 +0000
Message-ID: <248581.c1676194585@nixpkgs.nixlore.dev>
In-Reply-To: <248581@nixpkgs.nixlore.dev>
References: <248581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248581#issuecomment-1676194585
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1 package failed to build:
veilid

Result of `nixpkgs-review pr 248581` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- veilid

I updated my fork of nixpkgs and the veilid build went much farther! just a final linking step needed for darwin: `ld: framework not found Security`
