From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mosh-client interactions not completely hermetic
Date: Fri, 04 Sep 2020 00:59:58 +0000
Message-ID: <97061.c686838883@nixpkgs.nixlore.dev>
In-Reply-To: <97061@nixpkgs.nixlore.dev>
References: <97061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97061#issuecomment-686838883
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround, I currently run mosh like this in iTerm:

```
env PATH=/run/current-system/sw/bin/:/usr/local/bin:/bin:/usr/bin mosh $$HOST$$
```

That seems not ideal, but it works for now (:
