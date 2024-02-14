From: "kotatsuyaki" <kotatsuyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spyglass - personal search engine in Rust
Date: Wed, 14 Feb 2024 13:43:05 +0000
Message-ID: <208977.c1943796087@nixpkgs.nixlore.dev>
In-Reply-To: <208977@nixpkgs.nixlore.dev>
References: <208977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208977#issuecomment-1943796087
X-GitHub-Login: kotatsuyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone who want to use the `autoPatchelfHook` to patch the `.deb` releases: Spyglass’ current official binaries are linked with OpenSSL 1.1, which is EOL and thus marked as insecure in nixpkgs, so this isn't a viable solution.
