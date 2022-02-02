From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] supercollider: add plugin support; supercolliderPlugins.sc3-plugins: init at 3.11.1
Date: Wed, 02 Feb 2022 12:53:40 +0000
Message-ID: <147011.c1027912166@nixpkgs.nixlore.dev>
In-Reply-To: <147011@nixpkgs.nixlore.dev>
References: <147011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147011#issuecomment-1027912166
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've force-pushed again to update the maintainers (thank you @MrMebelMan!) and removed the NixOS test for now. I'll plan to make the NixOS test more worthwhile (I'll probably have it actually try to synthesize and capture something) and re-add it later

Edit: I also renamed the alias for combining just `supercollider`+`sc3-plugins` to `supercollider-with-sc3-plugins` since `<package>_<qualifier>` seems to be more for package versions rather than this, and `supercollider-with-sc3-plugins` sounds clearer for users
