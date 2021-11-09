From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 21.11 Feature Freeze
Date: Tue, 09 Nov 2021 15:19:05 +0000
Message-ID: <140168.c964250327@nixpkgs.nixlore.dev>
In-Reply-To: <140168@nixpkgs.nixlore.dev>
References: <140168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140168#issuecomment-964250327
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`julia` is an alias for julia 1.0.4, which is transitively unsafe by `libgit2-0.27.10`. As a consequence, `nix-shell -p julia` gives a warning and refuses to evaluate. Would like to see this changed, either by removing the dependency or updating the `julia` alias.
