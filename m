From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using `cargo build` returns linker cc not found
Date: Mon, 25 Jul 2022 13:11:24 +0000
Message-ID: <182812.c1194029572@nixpkgs.nixlore.dev>
In-Reply-To: <182812@nixpkgs.nixlore.dev>
References: <182812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182812#issuecomment-1194029572
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case you are looking for a quick solution/workaround: add gcc to your environment. Either to the packages in your system configuration, or `nix-shell -p rustc cargo gcc`
