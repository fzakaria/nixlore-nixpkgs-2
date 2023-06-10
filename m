From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-shell crashes on login
Date: Sat, 10 Jun 2023 19:03:54 +0000
Message-ID: <234265.c1585774056@nixpkgs.nixlore.dev>
In-Reply-To: <234265@nixpkgs.nixlore.dev>
References: <234265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234265#issuecomment-1585774056
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>So waiting at the login prompt for a while also seems to workaround the problem.

I have the same issue, for over a year. I think I can make Gnome crash indefinitely by typing my password quickly all the time -- it seems to require a few seconds between showing the password input field and me pressing enter.

I wonder if this is related to https://github.com/NixOS/nixpkgs/issues/103746. That issue can also be worked around with a [5s sleep](https://github.com/NixOS/nixpkgs/issues/103746#issuecomment-868771490).
