From: "nejucomo" <nejucomo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meld displays nothing in right pane when comparing directories
Date: Tue, 19 Dec 2023 01:09:29 +0000
Message-ID: <106844.c1861938825@nixpkgs.nixlore.dev>
In-Reply-To: <106844@nixpkgs.nixlore.dev>
References: <106844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106844#issuecomment-1861938825
X-GitHub-Login: nejucomo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, my understanding of `buildInputs` is that it should include runtime dependencies, in which case I would expect the `meld` derivation to wrap or patch binaries to ensure those dependencies are met at runtime. Is my understanding incorrect?
