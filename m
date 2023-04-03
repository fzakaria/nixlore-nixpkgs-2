From: "crawford" <crawford@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsclient cannot open display
Date: Mon, 03 Apr 2023 21:27:59 +0000
Message-ID: <224512.c1495005587@nixpkgs.nixlore.dev>
In-Reply-To: <224512@nixpkgs.nixlore.dev>
References: <224512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224512#issuecomment-1495005587
X-GitHub-Login: crawford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My apologies. I saw that you were the original author, so I figured you were my best bet.

It looks like home-manager might be avoiding this by (optionally) using socket activation. Something similar might work here, but I'm sure there's a more robust solution. I'll have to dig into it a bit when I have time.
