From: "martinjlowm" <martinjlowm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: granted: init at 0.4.0
Date: Sun, 13 Aug 2023 13:06:35 +0000
Message-ID: <198995.c1676355138@nixpkgs.nixlore.dev>
In-Reply-To: <198995@nixpkgs.nixlore.dev>
References: <198995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198995#issuecomment-1676355138
X-GitHub-Login: martinjlowm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the status on this one - is it still considered WIP? - it seems to build fine on darwin-x86_64. `0.14.2` is out now though (which also builds).

You can throw in:

```
ldflags = ''-X "github.com/${owner}/${pname}/internal/build.Version=${version}"'';
```

to mark it the right version.

I have an updated derivation for 0.14.2 with ldflags set: https://github.com/martinjlowm/nixpkgs/commit/7ef70cd6ab746bbb788b7c87064ea3fce53575e4
