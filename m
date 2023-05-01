From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asusctl: 4.5.8 -> 4.6.2
Date: Mon, 01 May 2023 02:14:40 +0000
Message-ID: <228951.c1529259343@nixpkgs.nixlore.dev>
In-Reply-To: <228951@nixpkgs.nixlore.dev>
References: <228951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228951#issuecomment-1529259343
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Talked to upstream maintainers last night, they are intending to only support RON going forward, which makes our job difficult, as RON is hard to encode in Nix in an obvious way. I think we'll have to make do with raw strings to make branch-off.
