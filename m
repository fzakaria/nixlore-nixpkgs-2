From: "jobojeha" <jobojeha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: Frequent segmentation faults in libappindicator
Date: Sat, 29 Aug 2020 13:29:30 +0000
Message-ID: <96063.c683290287@nixpkgs.nixlore.dev>
In-Reply-To: <96063@nixpkgs.nixlore.dev>
References: <96063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96063#issuecomment-683290287
X-GitHub-Login: jobojeha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> please try discord off of master to ensure this works:
> 
> ```
> NIX_PATH=nixpkgs=https://github.com/NixOS/nixpkgs/archive/master.tar.gz nix-shell -p discord --run Discord
> ```

I had this issue in Discord video conferences for the past two weeks with crashes every hour or so. The command @jonringer provided fixes it for me 🙏 Thanks a lot!
