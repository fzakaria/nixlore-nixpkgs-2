From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: build nodejs modules with fetchYarnDeps
Date: Mon, 21 Mar 2022 10:51:07 +0000
Message-ID: <165017.c1073749119@nixpkgs.nixlore.dev>
In-Reply-To: <165017@nixpkgs.nixlore.dev>
References: <165017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165017#issuecomment-1073749119
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Separated commits to make it easier to view changes.

Mh, that logic wasn't obvious for me from first glance. Having the commits named more descriptively than part1/part2 would've made it easier to understand for me probably. Thanks for squashing anyway.

> Warning messages appear during the build process

We're speaking about the mastodon-modules derivation, right? In https://github.com/NixOS/nixpkgs/pull/165036 I can only find the 

```
warning " > react-redux-loading-bar@4.0.8" has incorrect peer dependency "react-redux@^3.0.0 || ^4.0.0 || ^5.0.0".
```

warning, so I guess most of the problems solved themself? Also doesn't sound too dramatic. Weird though that they won't throw an error on incorrect version bounds.
