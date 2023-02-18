From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGraalvmNativeImage: allow overriding attributes
Date: Sat, 18 Feb 2023 12:14:25 +0000
Message-ID: <216855.r1304588066@nixpkgs.nixlore.dev>
In-Reply-To: <216855@nixpkgs.nixlore.dev>
References: <216855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216855#pullrequestreview-1304588066
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Oh, I see, you moved the setting of `-jar` flag into the derivation itself. Yeah, it works for me. Good solution.
```
~/work/nixpkgs PR-216855*
 > nix-build zprint_1.2.4_override.nix                                                      
/nix/store/4x8amznj77dsb3lph73ywsskdj4ax259-zprint-1.2.4

~/work/nixpkgs PR-216855*
 > /nix/store/4x8amznj77dsb3lph73ywsskdj4ax259-zprint-1.2.4/bin/zprint --version            
zprint-1.2.4
```

Reviewed-by: jakubgs <jakubgs@users.noreply.github.com>
