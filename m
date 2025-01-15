From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Wed, 15 Jan 2025 14:32:49 +0000
Message-ID: <234651.c2593021660@nixpkgs.nixlore.dev>
In-Reply-To: <234651@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#issuecomment-2593021660
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron, how do you think about leaving only `lib.extendMkDerivation` but adding the optional `removeAttrs` functionality, as mentioned in https://github.com/NixOS/nixpkgs/pull/234651#issuecomment-2525260937 ?

If people prefer the current implementation, I could still revert.
