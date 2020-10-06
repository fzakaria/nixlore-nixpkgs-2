From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-channel --update nixos removes nixos-20.09 channel
Date: Tue, 06 Oct 2020 13:47:59 +0000
Message-ID: <99552.c704281151@nixpkgs.nixlore.dev>
In-Reply-To: <99552@nixpkgs.nixlore.dev>
References: <99552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99552#issuecomment-704281151
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace if this only occurs with `nix-channel --add https://nixos.org/channels/nixos-20.09 nixos-20.09`, then I'm not sure it warrants a blocker. A user upgrading to NixOS 20.09 would do `nix-channel --add https://nixos.org/channels/nixos-20.09 nixos`.

When I tested `nix-channel --add https://nixos.org/channels/nixos-20.09 nixos` a couple of weeks ago, I didn't have an issue. @symphorien do you see the same issue with `nix-channel --add https://nixos.org/channels/nixos-20.09 nixos`?
