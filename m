From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/thinkfan: rewrite for 1.2 update
Date: Fri, 05 Feb 2021 21:42:45 +0000
Message-ID: <111624.c774304197@nixpkgs.nixlore.dev>
In-Reply-To: <111624@nixpkgs.nixlore.dev>
References: <111624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111624#issuecomment-774304197
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The fact that sensors does not fully respect the structure of the original yaml file is a bit disturbing, but after reading carefully the option descriptions I could get it to work.

I agree it would be better to stick to the original structure. I did it this way in order to check the sensor type, which is a key (not a value). I guess I could use assertions instead of a typed option, what do you think?
