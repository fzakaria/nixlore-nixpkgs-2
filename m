From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] cdparanoia: cleanup, fix build on powerpc
Date: Tue, 09 Feb 2021 04:13:55 +0000
Message-ID: <106413.c775649208@nixpkgs.nixlore.dev>
In-Reply-To: <106413@nixpkgs.nixlore.dev>
References: <106413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106413#issuecomment-775649208
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does it build on powerpc like this?
I also see

```
  nativeBuildInputs = lib.optional stdenv.isAarch64 autoreconfHook;
```

should this also be nonx86 then?
