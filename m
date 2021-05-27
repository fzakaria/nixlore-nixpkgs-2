From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovimUtils: pass plugin config with plugin
Date: Thu, 27 May 2021 20:03:43 +0000
Message-ID: <120445.c849905044@nixpkgs.nixlore.dev>
In-Reply-To: <120445@nixpkgs.nixlore.dev>
References: <120445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120445#issuecomment-849905044
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@expipiplus1 of course you were right, HM does 
```
     customRC = cfg.extraConfig
       + pkgs.lib.concatMapStrings pluginConfig cfg.plugins;
```
I dont think that's how it should be but I will defer the change to later.
