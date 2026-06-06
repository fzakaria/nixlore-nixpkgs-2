From: "ilyagr" <ilyagr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: set-environment doesn't affect environment in ssh -c with fish shell
Date: Sat, 06 Jun 2026 02:11:26 +0000
Message-ID: <173421.c4636983354@nixpkgs.nixlore.dev>
In-Reply-To: <173421@nixpkgs.nixlore.dev>
References: <173421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173421#issuecomment-4636983354
X-GitHub-Login: ilyagr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell, this bug is fixed in Nixos 26.05 due to it incorporating https://github.com/oh-my-fish/plugin-foreign-env/pull/28, which makes `fenv` compare an outside-bash env with the bash env.

The bug was still present as recently as Nixos 25.11.
