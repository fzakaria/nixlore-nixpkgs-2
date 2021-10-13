From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5Packages.sonnet: make the build deterministic
Date: Wed, 13 Oct 2021 08:53:55 +0000
Message-ID: <141463.c942079211@nixpkgs.nixlore.dev>
In-Reply-To: <141463@nixpkgs.nixlore.dev>
References: <141463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141463#issuecomment-942079211
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Even though programs should never depend on a particular QHash ordering, there may be situations where you temporarily need deterministic behavior, for example for debugging or regression testing.
```

This is not temporarily.
