From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts-lgc-plus: init at 20201206-phase3
Date: Fri, 25 Nov 2022 16:14:14 +0000
Message-ID: <201951.c1327668318@nixpkgs.nixlore.dev>
In-Reply-To: <201951@nixpkgs.nixlore.dev>
References: <201951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201951#issuecomment-1327668318
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here is another, a little more tricky approach which I'm currently working on: Detecting the locale of the user, as well as all of their `i18n.supportedLocales`, and then installing exactly the fonts needed for these locales (plus maybe those already listed in `noto-fonts-common`, to ensure you can display latin letters, which is essential for non-translated programs, as well as nix code). i.e. Noto Sans Arabic for ar_AE, and so on. What do you think about making use of this mechanism in the plasma module? I think that it would disrupt least users, and those who really want full unicode coverage can still get it by putting `noto-fonts` in their `fonts.fonts`. However, this will take me a while, since I'll have to examine all the noto fonts in regard of which unix-locale they fit into.

I am going to implement the second aproach, but it's going to take me some time
