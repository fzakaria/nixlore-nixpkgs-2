From: "zvictor" <zvictor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: session manager plugin for awscli2
Date: Mon, 04 Nov 2024 12:00:09 +0000
Message-ID: <217443.c2454528667@nixpkgs.nixlore.dev>
In-Reply-To: <217443@nixpkgs.nixlore.dev>
References: <217443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217443#issuecomment-2454528667
X-GitHub-Login: zvictor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What you need is `ssm-session-manager-plugin`.

Try:
```nix
nix-shell -p awscli2 ssm-session-manager-plugin --run "aws ssm start-session --target <your-target>"
```
