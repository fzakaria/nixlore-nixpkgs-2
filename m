From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc11: Update back to 11.3 on Darwin
Date: Sat, 05 Nov 2022 17:10:37 +0000
Message-ID: <196565.c1304591833@nixpkgs.nixlore.dev>
In-Reply-To: <196565@nixpkgs.nixlore.dev>
References: <196565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196565#issuecomment-1304591833
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's been a week, and here are the results of the new eval:

- x86_64: https://hydra.nixos.org/eval/1784232?compare=1783745
- aarch64: https://hydra.nixos.org/eval/1784232?compare=1783740

There are a lot of timeouts with empty logs which I'm not sure how to fix.
