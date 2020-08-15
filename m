From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mailnag: enable to configure plugins
Date: Sat, 15 Aug 2020 17:14:32 +0000
Message-ID: <94202.r468006259@nixpkgs.nixlore.dev>
In-Reply-To: <94202@nixpkgs.nixlore.dev>
References: <94202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94202#pullrequestreview-468006259
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think this is good.
It would be preferable to have it do something like a symlinkJoin all the packages into a new derivation, so you don't have to rebuild mailnag. But that's way more involved, and since it will use the same `mailnag.withPackages` convention, that can be done at a later time.

```
https://github.com/NixOS/nixpkgs/pull/94202
2 packages built:
mailnag mailnagWithPlugins
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
