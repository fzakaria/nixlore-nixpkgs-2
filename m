From: "Michael-J-Ward" <Michael-J-Ward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning: name collision in input Nix expressions, skipping '/Users/wu/.nix-defexpr/channels_root/nixpkgs'
Date: Sat, 12 Mar 2022 19:21:17 +0000
Message-ID: <136136.c1065947260@nixpkgs.nixlore.dev>
In-Reply-To: <136136@nixpkgs.nixlore.dev>
References: <136136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136136#issuecomment-1065947260
X-GitHub-Login: Michael-J-Ward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, as someone that's learning `nix` i was a little surprised by this.

`nix-channel --rollback` doesn't touch `~/.nix-channels`

So if you arrive at this issue, `--rollback` will only temporarily fix it until the next time you run `nix-channel --update`

The real solution is to run `nix-channel --remove <offending-channel>`
