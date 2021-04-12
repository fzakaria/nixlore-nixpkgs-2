From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client segmentation fault on nixos-unstable
Date: Mon, 12 Apr 2021 18:30:41 +0000
Message-ID: <119029.c818033225@nixpkgs.nixlore.dev>
In-Reply-To: <119029@nixpkgs.nixlore.dev>
References: <119029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119029#issuecomment-818033225
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm able to run this on unstable, and have the gui launch. I did notice
```
/run/current-system/sw/bin/nextcloud
```

You are likely running nextcloud from your system, and not from nix-shell, try `nix-shell --pure -p nextcloud-client --run nextcloud`
