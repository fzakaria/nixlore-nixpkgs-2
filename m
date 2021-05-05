From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity-gtk3: re-introduce at 3.0.2
Date: Wed, 05 May 2021 13:43:30 +0000
Message-ID: <121788.c832698517@nixpkgs.nixlore.dev>
In-Reply-To: <121788@nixpkgs.nixlore.dev>
References: <121788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121788#issuecomment-832698517
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also some minor cleanups.

If I may add to that, could we please make it more explicit that the patch is coming from a PR? If you append `.patch` to a PR commit URL and resolve that instead of copying it straight to your Nix file, then GitHub will change the URL from `…/pull/<PR-number>/commits/<commit-id>` to `.../commit/<commit-id>`. It's hard to associate the resulting link with the PR it came from because GitHub will now just tell you it's "not from this repository".

![grafik](https://user-images.githubusercontent.com/23431373/117148682-c07cf580-adb6-11eb-8a1b-4b7fb08672c3.png)

A comment with a link to the PR
```nix
# https://github.com/audacity/audacity/pull/831
```
or changing the url to the PR commit
```nix
url = "https://github.com/audacity/audacity/pull/831/commits/007852e51fcbb5f1f359d112f28b8984a604dac6.patch";
```
/ entire PR (includes all PR commits so may change more frequently)
```nix
url = "https://github.com/audacity/audacity/pull/831.patch";
```
would be alot nicer.
