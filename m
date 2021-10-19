From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-c-common: 0.6.12 -> 0.6.14
Date: Tue, 19 Oct 2021 10:13:24 +0000
Message-ID: <141925.c946579076@nixpkgs.nixlore.dev>
In-Reply-To: <141925@nixpkgs.nixlore.dev>
References: <141925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141925#issuecomment-946579076
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This yields a hash mismatch on Darwin: <https://hydra.nixos.org/build/156359688/nixlog/1>, this is most likely due to darwin's filesystem being case insensitive.
