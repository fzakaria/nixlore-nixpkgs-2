From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: Move options into now freeForm extraOptions
Date: Fri, 21 Jul 2023 12:28:47 +0000
Message-ID: <212430.c1645504963@nixpkgs.nixlore.dev>
In-Reply-To: <212430@nixpkgs.nixlore.dev>
References: <212430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212430#issuecomment-1645504963
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @Ma27 and @SuperSandro2000 . I moved the existing options into extraOptions and converted it into a freeForm type. One thing missing and I'm not sure how to integrate it: Merge `cfg.hostName` into `extraOptions.trusted_domains`

```
'trusted_domains' => ${writePhpArray ([ cfg.hostName ] ++ c.extraTrustedDomains)},
```
