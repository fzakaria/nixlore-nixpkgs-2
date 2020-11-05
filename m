From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] libass 0.14.0 -> 0.15.0
Date: Thu, 05 Nov 2020 17:48:38 +0000
Message-ID: <101983.c722535793@nixpkgs.nixlore.dev>
In-Reply-To: <101983@nixpkgs.nixlore.dev>
References: <101983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101983#issuecomment-722535793
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The *why* should really go into the commit message. Like so:

```
libass: 0.14.0 -> 0.15.0

Harfbuzz is now being required unconditionally.

Fixes: CVE-2020-26682
```

You are also missing a colon after the attribute.
