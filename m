From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs spyder - ERROR: Could not find a version that satisfies the requirement parso==0.7.0 (from spyder==4.1.4) (from versions: none)
Date: Sat, 03 Oct 2020 12:52:03 +0000
Message-ID: <99455.c703098888@nixpkgs.nixlore.dev>
In-Reply-To: <99455@nixpkgs.nixlore.dev>
References: <99455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99455#issuecomment-703098888
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works just fine here, both on master and the 20.09 channel:
```
nix build -f channel:nixos-20.09 spyder
```

Your channels (in the nix-info output) look pretty non-standard.  Are you hosting them yourself?
Anyhow, please update the channels, they are two weeks out-of-date.
