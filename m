From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.intake: disable flaky darwin test
Date: Fri, 05 Nov 2021 04:41:48 +0000
Message-ID: <144698.c961623577@nixpkgs.nixlore.dev>
In-Reply-To: <144698@nixpkgs.nixlore.dev>
References: <144698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144698#issuecomment-961623577
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix log /nix/store/w2c29qdvnd0lf7m9lbq0z9gwsryj550i-python3.8-intake-0.6.4.drv | ix
http://ix.io/3E4f
$ nix log /nix/store/pszpm677mvjps3fpji7353mw91wwywic-python3.9-intake-0.6.4.drv | ix    
http://ix.io/3E4g
```
