From: "storvik" <storvik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `flutter build apk` fails
Date: Fri, 12 May 2023 12:52:18 +0000
Message-ID: <231247.c1545697997@nixpkgs.nixlore.dev>
In-Reply-To: <231247@nixpkgs.nixlore.dev>
References: <231247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231247#issuecomment-1545697997
X-GitHub-Login: storvik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it to work using android-nixpkgs! I had to use `GRADLE_OPTS` and point to aapt2 in `build-tools-33-0-0`. Seems like there's some incompatibility with aapt2 from `build-tools-30-0-3`. Didn't help that I'm not that familiar with android app development and its tooling either. Thanks for all the pointers :tada: 

Must say that was a lot of hassle just to get those material 3 switches in my app, but so worth it!
