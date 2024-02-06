From: "jtara1" <jtara1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nerd Dictation
Date: Tue, 06 Feb 2024 22:50:36 +0000
Message-ID: <176121.c1930902136@nixpkgs.nixlore.dev>
In-Reply-To: <176121@nixpkgs.nixlore.dev>
References: <176121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176121#issuecomment-1930902136
X-GitHub-Login: jtara1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I packaged it myself, a little more hacky than the standard nix way, but it works.

```shell
nix run 'github:jtara1/dictation#nerd-dictation'
```

or your can import my flake in your inputs then add the package to your `environment.systemPackages` or `home.packages`. See my [flake](https://github.com/jtara1/dictation/blob/main/flake.nix) and [readme](https://github.com/jtara1/dictation). 

---

If I made a PR for nixpkgs for this like #185148, I'd probably just need to patch the vosk-api python that links and imports C lib for vosk.
