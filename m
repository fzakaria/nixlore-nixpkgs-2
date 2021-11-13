From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apkeep: fix darwin build
Date: Sat, 13 Nov 2021 08:26:11 +0000
Message-ID: <145452.c967804490@nixpkgs.nixlore.dev>
In-Reply-To: <145452@nixpkgs.nixlore.dev>
References: <145452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145452#issuecomment-967804490
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `aarch64-linux` failure is related to this: https://github.com/EFForg/apkeep/blob/0.6.0/.cargo/config.toml#L8 it looks like the way invoke rust assumes we're doing a cross compilation, there's some mention of it in https://github.com/rust-lang/cargo/issues/5754.
