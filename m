From: "kinnison" <kinnison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] rustup: 1.22.1 -> 1.23.1
Date: Sat, 01 May 2021 16:20:43 +0000
Message-ID: <118897.c830657006@nixpkgs.nixlore.dev>
In-Reply-To: <118897@nixpkgs.nixlore.dev>
References: <118897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118897#issuecomment-830657006
X-GitHub-Login: kinnison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aah yes, we regularly make use of newer rust features in rustup.  You *could* patch the `const` out of that function  (https://github.com/rust-lang/rustup/blob/master/src/dist/manifest.rs#L72) since it's not exactly performance critical and frankly the compiler will almost certainly inline it anyway in release mode.
