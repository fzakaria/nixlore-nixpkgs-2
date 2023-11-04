From: "C0D3-M4513R" <C0D3-M4513R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [osu-lazer] The game cannot detect the tablet.
Date: Sat, 04 Nov 2023 21:04:29 +0000
Message-ID: <146636.c1793554660@nixpkgs.nixlore.dev>
In-Reply-To: <146636@nixpkgs.nixlore.dev>
References: <146636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146636#issuecomment-1793554660
X-GitHub-Login: C0D3-M4513R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

still an issue: 
![image](https://github.com/NixOS/nixpkgs/assets/28912031/6f3010e1-3b8a-4507-8544-dc27e056bf84)


So turns out that manually adding opentabletdriver via `hardware.opentabletdriver.enable = true;` will kind of fix things... But osu is supposed to completely include opentabletdriver and make it irrelevant for most use cases, by packaging it inside of osu.

And the screenshot hopefully makes clear that there is still some breakage here.

Also even with opentabletdriver the cursor tp's all over the place. So there is additional breakage there.

Anything other than Fullscreen mode in osu will, due to the cursor tp things, not work.
