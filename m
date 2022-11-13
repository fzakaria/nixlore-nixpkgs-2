From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nscd: add option to use nsncd, init nsncd
Date: Sun, 13 Nov 2022 14:07:00 +0000
Message-ID: <196917.c1312739781@nixpkgs.nixlore.dev>
In-Reply-To: <196917@nixpkgs.nixlore.dev>
References: <196917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196917#issuecomment-1312739781
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very nice. Now that we have this, what about disabling caching by default?
I think the issues caused by cached DNS queries are surprising enough that running nscd should be a conscious decision.
