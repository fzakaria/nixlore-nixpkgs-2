From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Byobu doesn't work
Date: Mon, 26 Jul 2021 01:34:01 +0000
Message-ID: <131353.c886307820@nixpkgs.nixlore.dev>
In-Reply-To: <131353@nixpkgs.nixlore.dev>
References: <131353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131353#issuecomment-886307820
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I could not reproduce the issue on my (flake) system configuration.
I tried running Byobu without tmux or screen and there was an error. I used this command: `nix-shell -p byobu --run byobu`, after making sure to `rm -rf ~/.config/byobu`.
I then tried with the screen backend `nix-shell -p byobu screen --run byobu` and it used the screen backend automatically.
Similarly, the tmux backend was automatically picked up and worked with no problem.

@notfed do you have any byobu configuration file in `$HOME/.config/byobu` lingering?
