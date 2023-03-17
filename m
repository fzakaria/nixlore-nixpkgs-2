From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustc: 1.67.1 -> 1.68.1
Date: Fri, 17 Mar 2023 13:31:39 +0000
Message-ID: <220373.c1473850290@nixpkgs.nixlore.dev>
In-Reply-To: <220373@nixpkgs.nixlore.dev>
References: <220373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220373#issuecomment-1473850290
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we enable fresh stabilized [sparse-registry](https://github.com/rust-lang/cargo/pull/11224/) for `fetchCargoTarball`? This can dramatically improve the fetching speed if we need a treewide hash update anyway.
