From: "jeffguorg" <jeffguorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Allow override allowGoReference for gophernotes
Date: Sun, 30 Jul 2023 03:31:50 +0000
Message-ID: <197582.c1657007254@nixpkgs.nixlore.dev>
In-Reply-To: <197582@nixpkgs.nixlore.dev>
References: <197582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197582#issuecomment-1657007254
X-GitHub-Login: jeffguorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh, when i came back to this pr, i find that one can override it like

```nix
    gophernotes.overrideAttrs (finalAttrs: prevAttrs: {
      allowGoReference = true;
    })
```

i didn't know how to override a derivation at that time.
