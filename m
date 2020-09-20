From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix: Nix cannot be install without `libcrypto.so.1.1` in the environment
Date: Sun, 20 Sep 2020 08:02:28 +0000
Message-ID: <98286.c695758224@nixpkgs.nixlore.dev>
In-Reply-To: <98286@nixpkgs.nixlore.dev>
References: <98286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98286#issuecomment-695758224
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien 
* `LD_LIBRARY_PATH` is empty.
* Nix hasn't been (successfully) installed yet. There is no file named `ldd` in `/nix`.
