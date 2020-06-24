From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris: crashes when trying to open a file selection dialog
Date: Wed, 24 Jun 2020 23:19:28 +0000
Message-ID: <90645.c649123127@nixpkgs.nixlore.dev>
In-Reply-To: <90645@nixpkgs.nixlore.dev>
References: <90645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90645#issuecomment-649123127
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the unstable release usually lags a few days to a week, but 5 months doesn't seem right at all.

The current unstable release is only 2 days behind https://releases.nixos.org/nixpkgs/nixpkgs-20.09pre231837.2cd2e7267e5 . What's more likely is that you have 2 different channels.

try doing:
```
nix-channel --list
sudo nix-channel --list
```
they will likely be different
