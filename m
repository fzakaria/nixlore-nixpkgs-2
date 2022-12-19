From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 'gnome-online-accounts': Signing in with Google account doesn't work
Date: Mon, 19 Dec 2022 01:40:12 +0000
Message-ID: <202862.c1356962722@nixpkgs.nixlore.dev>
In-Reply-To: <202862@nixpkgs.nixlore.dev>
References: <202862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202862#issuecomment-1356962722
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't normally use these programs so I just basically let it sit for a week to see if the problem dissapears :laughing:
I updated 22.11 to 0938d73bb143f4ae037143572f11f4338c7b2d1c today, though, and the issue still occurs, so decided to investigate a little more.

The issue did not occur when I ran epiphany under `Xephyr`.
Thinking it might be a driver thing, I tried switching from nvidia to nouveau, and sure enough that also resolved the issue.

@MikiVanousek are you using nvidia graphics by any chance? If so, did you switch drivers or mux modes last week?
