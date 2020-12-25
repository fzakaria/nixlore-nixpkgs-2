From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-wayland: fix ScreenCast #106812
Date: Fri, 25 Dec 2020 10:46:52 +0000
Message-ID: <106815.c751231083@nixpkgs.nixlore.dev>
In-Reply-To: <106815@nixpkgs.nixlore.dev>
References: <106815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106815#issuecomment-751231083
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you so much @calbrecht! Next post-pandemic beer or similar is on me 😀

```
  exec systemctl --user import-environment
```
In the Sway config is what was needed to get everything working. 👍 

More on-topic for this PR:
* I can confirm that this PR on top of the current master branch is working as intended.
* It works **without** using the `nixpkgs-wayland` overlay

I think is ready to be merged.
I will start a test whether this also works on top of 20.09 (will take a few hours to compile firefox) for a potential backport.
