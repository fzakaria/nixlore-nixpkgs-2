From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init Mobilizon
Date: Sat, 16 Apr 2022 14:42:58 +0000
Message-ID: <119132.c1100678597@nixpkgs.nixlore.dev>
In-Reply-To: <119132@nixpkgs.nixlore.dev>
References: <119132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119132#issuecomment-1100678597
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada Thx, I already tried that but then at least two elixir packages stop building: tesla and plug. They display almost the same error, but the other way around:

```
  * Compile time value was set to: %{"application/activity+json" => ["activity+json"], "application/jrd+json" => ["jrd-json"], "application/ld+json" => ["activity-json"], "application/xrd+xml" => ["xrd-xml"]}
  * Runtime value was not set
```

https://github.com/erictapen/nixpkgs/commit/9d5b1c877a94f03b4062ef04865bdfe9362644cf
