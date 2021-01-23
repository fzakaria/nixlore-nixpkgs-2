From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wasmer: make cargoHash invariant to the Python version
Date: Sat, 23 Jan 2021 13:26:22 +0000
Message-ID: <110580.c766037502@nixpkgs.nixlore.dev>
In-Reply-To: <110580@nixpkgs.nixlore.dev>
References: <110580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110580#issuecomment-766037502
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried that initially but the cargoHash changed with different python versions.

Could you elaborate what you mean? With this change, you can build `wasmer` with different Python versions without changing the hash.
