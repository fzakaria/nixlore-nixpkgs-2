From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rework androidenv package list generation
Date: Sun, 25 Oct 2020 06:02:19 +0000
Message-ID: <89775.c716099453@nixpkgs.nixlore.dev>
In-Reply-To: <89775@nixpkgs.nixlore.dev>
References: <89775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89775#issuecomment-716099453
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@charvp So, it looks like the same thing is happening with all the packages you noticed are missing. The newest Google repo XML doesn't seem to include the docs anymore (and they don't even show up in Android Studio...)

[Others seem to be having the same issue](https://stackoverflow.com/questions/61658324/can-i-use-documentation-for-android-sdk-offline) - that being said, the packages are still available on Google's servers, but just aren't in the repo XML. I'm not sure where this change was announced or if Google just quietly dropped support for this.

I might have to dig up an old XML and tweak the mkrepo script a bit so it doesn't replace newer packages, or something.
