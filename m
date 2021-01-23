From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix run ...` error: unfree license, but no option to allow unfree
Date: Sat, 23 Jan 2021 17:32:00 +0000
Message-ID: <109421.c766146003@nixpkgs.nixlore.dev>
In-Reply-To: <109421@nixpkgs.nixlore.dev>
References: <109421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109421#issuecomment-766146003
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Nix 2.4, you will need to pass `--impure` to allow Nix to read config / environment variables.
