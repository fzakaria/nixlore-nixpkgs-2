From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SPAdes: add python dependency
Date: Sat, 28 Nov 2020 08:36:15 +0000
Message-ID: <89778.c735117514@nixpkgs.nixlore.dev>
In-Reply-To: <89778@nixpkgs.nixlore.dev>
References: <89778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89778#issuecomment-735117514
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Confirmed, patch still required:

```
~/g/nixpkgs on 8256fc2da56 ⨯ nix shell .#SPAdes -c spades.py
/usr/bin/env: ‘python’: No such file or directory    
```
