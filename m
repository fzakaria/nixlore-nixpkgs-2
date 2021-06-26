From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AWS Client VPN for Linux
Date: Sat, 26 Jun 2021 19:44:08 +0000
Message-ID: <128022.c869052618@nixpkgs.nixlore.dev>
In-Reply-To: <128022@nixpkgs.nixlore.dev>
References: <128022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128022#issuecomment-869052618
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the tip about aws-vpn-client! I hadn't found that (we just switched to AWS VPN at work so I'm trying to make anything work right now :sweat_smile: )

> though, since you already started to work on this, let's maybe file a pr in nixpkgs to tackle it there

sounds good to me. I'll open a PR later today.

side note: I'm now leaning toward the `buildFHSUserEnv` approach, because I could see it being the case that there's some integrity check in the code and it doesn't like its binaries being modified. The fact that there's no debugging information along with `Please report the issue` seems suspiciously like a failed integrity check..
