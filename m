From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: 1.1.6 -> 2.0.6
Date: Thu, 09 Dec 2021 18:12:31 +0000
Message-ID: <148479.c990100081@nixpkgs.nixlore.dev>
In-Reply-To: <148479@nixpkgs.nixlore.dev>
References: <148479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148479#issuecomment-990100081
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could we also keep v1 of vcv-rack? It has about 1,000+ more modules than VCV Rack 2 does at this time - some of which the authors have stated will never be updated.

Being able to still use VCV v1 is undeniably something important, and good to have.

NB: After this update, VCV v1 will still part of the history of Nixpkgs. As such, it will still be usable as long as the upstream source is available, albeit being a bit more difficult to discover. Now, I don't know if it is scheduled to be worked on independently of v2, or if it's scheduled to die upstream. If it is still patched for bugs upstream then yes, 100%, we should have separate packages for v1 and v2. However I was under the impression that v1 would be practically abandoned.

Personally, I don't mind extending the scope of this PR to create a new package in nixpkgs, and keep the v1 where it's at.

- Option 1: we move on and update v1 to v2, knowing it still allows people to run the older version, but that it's less transparent how to install v1 (need to pin an older nixpkgs), or
- Option 2: we create a new package for v2, to which the `vcv-rack` will default to, but there will still be a `vcv-rack1` package available to install v1.

@Ralith @ddelabru @Moredread @nathyong what do you people think about these two options?
