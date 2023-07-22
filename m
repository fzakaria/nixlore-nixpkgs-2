From: "toloveru" <toloveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdeconnect: fatal SSL Error: "The Certificate has expired"
Date: Sat, 22 Jul 2023 17:24:10 +0000
Message-ID: <240606.c1646634281@nixpkgs.nixlore.dev>
In-Reply-To: <240606@nixpkgs.nixlore.dev>
References: <240606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240606#issuecomment-1646634281
X-GitHub-Login: toloveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I messed with this for hours now, and finally found the solution. I was looking at KDE Connect's source code, strace'd the executable, tried to use KDE Connect on Android, iOS and iPadOS... Hours upon hours wasted on this, and many profanities exclaimed along the way. Eventually I found that it's as easy as selecting the two options below and restarting the app. Hopefully it will help you and possibly others coming across this issue.

![IMG_2959](https://github.com/NixOS/nixpkgs/assets/19938179/0159781f-13dc-497e-8006-d39382664f9c)
