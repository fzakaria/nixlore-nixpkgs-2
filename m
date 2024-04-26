From: "MMesch" <MMesch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gephi can't initialize graph window
Date: Fri, 26 Apr 2024 12:39:54 +0000
Message-ID: <202025.c2079309090@nixpkgs.nixlore.dev>
In-Reply-To: <202025@nixpkgs.nixlore.dev>
References: <202025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202025#issuecomment-2079309090
X-GitHub-Login: MMesch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround by @ErinvanderVeen :

> Download the latest release here: https://github.com/gephi/gephi/releases/tag/v0.10.1
> Extract it.

```
cd gephi-0.10.1-linux-x64/gephi-0.10.1/bin
NIXPKGS_ALLOW_UNFREE=1 nix run nixpkgs#steam-run --impure -- ./gephi
```

works for me and another colleague confirmed as well :+1:
