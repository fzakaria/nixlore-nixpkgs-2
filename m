From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kops: 1.24.3 -> 1.25.1
Date: Fri, 30 Sep 2022 06:38:13 +0000
Message-ID: <193562.c1263168494@nixpkgs.nixlore.dev>
In-Reply-To: <193562@nixpkgs.nixlore.dev>
References: <193562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193562#issuecomment-1263168494
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version tags doesn't match
```
  kops_1_24 = mkKops rec {
    version = "1.25.1";
    sha256 = "sha256-wKmEdcORXBKQ1AjYr0tNimxs//tSNPO3VQpEPC2mieA=";
    rev = "v${version}";
  };
```
