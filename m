From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openethereum: mark as broken
Date: Sat, 20 Nov 2021 23:01:27 +0000
Message-ID: <140762.c974723616@nixpkgs.nixlore.dev>
In-Reply-To: <140762@nixpkgs.nixlore.dev>
References: <140762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140762#issuecomment-974723616
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even the recently released v3.3.0 doesn't work with Rust 1.53. I don't see this to be fixed upstream anytime soon. So I think it is OK to mark this as broken.

See https://github.com/paritytech/lunarity/issues/12 and https://github.com/openethereum/openethereum/issues/547
