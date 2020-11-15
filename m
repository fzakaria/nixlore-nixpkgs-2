From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Session Crashes with Auto-Login
Date: Sun, 15 Nov 2020 16:36:12 +0000
Message-ID: <103746.c727598383@nixpkgs.nixlore.dev>
In-Reply-To: <103746@nixpkgs.nixlore.dev>
References: <103746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103746#issuecomment-727598383
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you reproduce your issue with the gnome3 test machine? Not sure if this would be relevant but you could apply [this](https://gist.github.com/SCOTT-HAMILTON/d4a00105b641019d8fd54d93b25d3894) patch (and more to get something as close as possible to your config). And then run
 > nix-build -A nixosTests.gnome3

I don't get any issues with it but I guess this must be done on your machine as it looks like an hardware specific issue.
