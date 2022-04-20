From: "yaitskov" <yaitskov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Referrig haskell-stack-trace-plugin dependency breaks build
Date: Wed, 20 Apr 2022 05:48:06 +0000
Message-ID: <169397.c1103495739@nixpkgs.nixlore.dev>
In-Reply-To: <169397@nixpkgs.nixlore.dev>
References: <169397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169397#issuecomment-1103495739
X-GitHub-Login: yaitskov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overlay with newer plugin version (0.1.3.0 vs 0.1.1.0) doesn't have such issue:

```
haskell-stack-trace-plugin = dontCheck (hfinal.callHackageDirect {
      pkg = "haskell-stack-trace-plugin";
      ver = "0.1.3.0";
      sha256 = "12rrf87pvgyjrjv49s6m6knpg3rynyk8kk9hl3vcmsn2xxhc3z8l";
    } { });    
```
