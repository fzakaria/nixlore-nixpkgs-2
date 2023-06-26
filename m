From: "pschyska" <pschyska@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim/wrapper.nix bug, wrapperArgs applied twice to makeWrapper
Date: Mon, 26 Jun 2023 11:16:34 +0000
Message-ID: <231172.c1607254579@nixpkgs.nixlore.dev>
In-Reply-To: <231172@nixpkgs.nixlore.dev>
References: <231172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231172#issuecomment-1607254579
X-GitHub-Login: pschyska
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto Sorry for the noise, I think I have another issue. I must have broken quoting when trying to unroll my wrappers manually to debug, noticed the duplication and got vim's "too many --cmd's" error.
I'm not close to 10 -c or --cmd, and only the lowest wrapper duplicates the args - the following layers are `makeWrapper` based anyways.
