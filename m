From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mailnag: enable to configure plugins
Date: Fri, 14 Aug 2020 21:04:45 +0000
Message-ID: <94202.r467874407@nixpkgs.nixlore.dev>
In-Reply-To: <94202@nixpkgs.nixlore.dev>
References: <94202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94202#pullrequestreview-467874407
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

since it's just one plugin, i think this is fine.
If more are added, it might be worthwhile to refactor it so that it's a little easier to bring in plugins (e.g. `plugins = callPackage ./plugins.nix` )

```
https://github.com/NixOS/nixpkgs/pull/94202
1 package built:
mailnag
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
