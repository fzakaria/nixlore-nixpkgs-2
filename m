From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild --use-remote-sudo fails with sudo error
Date: Sat, 09 Oct 2021 15:31:34 +0000
Message-ID: <118655.c939315099@nixpkgs.nixlore.dev>
In-Reply-To: <118655@nixpkgs.nixlore.dev>
References: <118655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118655#issuecomment-939315099
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am also trying `--use-remote-sudo` but it fails with another; also cryptic error:
> 
> ```
> $ nixos-rebuild switch --flake .#ryzen --use-remote-sudo --target-host ryzen
> sudo: a terminal is required to read the password; either use the -S option to read from standard input or configure an askpass helpe
> ```

This can be solved by setting `NIX_SSHOPTS` to `-t`
