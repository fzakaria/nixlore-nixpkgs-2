From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: dont set headers in static web-app nix file or make them replaceable
Date: Fri, 27 Aug 2021 18:04:42 +0000
Message-ID: <120223.c907378934@nixpkgs.nixlore.dev>
In-Reply-To: <120223@nixpkgs.nixlore.dev>
References: <120223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120223#issuecomment-907378934
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps we can set headers in an RFC42-style way such as:

``` nix
{
  headers = {
    "Referrer-Policy" = "no-referrer";
  };
}
```

This would be an addition that should be in the `nginx`-module itself though. Unfortunately I already have way too much other todos right now, so I don't really want to start another (IMHO) non-trivial task here, so feel free to take over @nivadis @aanderse :)
