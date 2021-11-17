From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kwin_wayland segfaults on plasma 5.23.2+
Date: Wed, 17 Nov 2021 01:14:32 +0000
Message-ID: <145576.c971014209@nixpkgs.nixlore.dev>
In-Reply-To: <145576@nixpkgs.nixlore.dev>
References: <145576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145576#issuecomment-971014209
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This environment variable was the culprit:
```
KWIN_COMPOSE = "O2ES";
```

Removing it made things work again.
