From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pv: remove name override
Date: Sat, 24 Sep 2022 10:49:41 +0000
Message-ID: <192739.c1256937561@nixpkgs.nixlore.dev>
In-Reply-To: <192739@nixpkgs.nixlore.dev>
References: <192739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192739#issuecomment-1256937561
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this happened because https://github.com/NixOS/nixpkgs/pull/132359 is not in master when #137605 merges and ca1731455d0530a1091ecfca32f744a425eabd53 reintroduces it when resolving the conflict.
