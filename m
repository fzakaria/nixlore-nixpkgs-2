From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-toolsai.jupyter: drop synthetic install timestamp
Date: Sun, 13 Dec 2026 22:14:17 +0000
Message-ID: <598415.c7681446032@nixpkgs.nixlore.dev>
In-Reply-To: <598415@nixpkgs.nixlore.dev>
References: <598415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598415#issuecomment-7681446032
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RossSmyth You’re right that the store path is determined by the build inputs. By “output hash,” I meant the SHA-256 hash of the built package’s contents, computed with `nix hash path`. I ran `nix build --rebuild` on x86_64-linux, and Nix verified that the rebuilt package matched the original output of the patched recipe.
