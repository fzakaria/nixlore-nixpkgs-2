From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNS broke for most programs after recent update on the nixos-unstable channel
Date: Fri, 25 Dec 2020 06:15:40 +0000
Message-ID: <107537.c751183107@nixpkgs.nixlore.dev>
In-Reply-To: <107537@nixpkgs.nixlore.dev>
References: <107537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107537#issuecomment-751183107
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @flokli that worked! (though I have to manually edit the service file since automatic GC kicked in and I cannot rebuild my systemfacepalm)
> 

Since we now have a workaround, maybe we should pin this issue, so ppl with broken DNS can find it easily?

And thanks for the quick action @flokli !

> Also, I feel like there should be a basic network connectivity test to prevent bugs like this from being merged into the unstable channel.

I agree, but I thought we actually have them for unstable?
