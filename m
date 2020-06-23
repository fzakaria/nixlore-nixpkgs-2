From: "witchof0x20" <witchof0x20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust Nightly is missing a library
Date: Tue, 23 Jun 2020 00:15:59 +0000
Message-ID: <91314.c647832284@nixpkgs.nixlore.dev>
In-Reply-To: <91314@nixpkgs.nixlore.dev>
References: <91314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91314#issuecomment-647832284
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm investigating patching the files in lib
This issue may have been introduced by rust-lang/rust#72696 so it's likely the new zlib dependency shows up in the LLVM libraries
