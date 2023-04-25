From: "ingon" <ingon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest ansible fails to run with "unsupported locale setting"
Date: Tue, 25 Apr 2023 12:26:21 +0000
Message-ID: <223151.c1521702680@nixpkgs.nixlore.dev>
In-Reply-To: <223151@nixpkgs.nixlore.dev>
References: <223151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223151#issuecomment-1521702680
X-GitHub-Login: ingon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@casty8 I just added 
```
          LC_ALL="C.UTF-8";
```
to my flake's `devShell` and moved on. Haven't had the time to come back and research what's the issue properly.
