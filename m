From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dialect: 2.0.2 -> 2.1.1
Date: Sat, 22 Oct 2022 15:33:27 +0000
Message-ID: <197230.c1287828890@nixpkgs.nixlore.dev>
In-Reply-To: <197230@nixpkgs.nixlore.dev>
References: <197230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197230#issuecomment-1287828890
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So please add

```nix
  passthru = {
    updateScript = nix-update-script {
      attrPath = pname;
    };
  };
```
