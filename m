From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gamescope w/ steam (and steam-gamescope) don't work
Date: Mon, 18 Sep 2023 16:31:03 +0000
Message-ID: <255787.c1723903409@nixpkgs.nixlore.dev>
In-Reply-To: <255787@nixpkgs.nixlore.dev>
References: <255787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255787#issuecomment-1723903409
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I did think to try that (I'm desperate to test HDR while I have access to an HDR display for a couple weeks). Still no luck. I even (trivially) managed to launch Sway under `gamescope` and then starting Steam... same result.

I even tried undo-ing some quirky things (like having steam's homedir pollution moved to a separate zfs dataset, not sure if that would affect any sort of FHS-y stuff?) but that didn't help either.

It's rather odd - the only hits for the error message I (maybe) identified point to a missing font, which, as evidenced by Steam running bare under Sway, shouldn't be an issue.
