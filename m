From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: detect duplicate modules
Date: Thu, 15 Dec 2022 12:09:47 +0000
Message-ID: <206061.c1352969433@nixpkgs.nixlore.dev>
In-Reply-To: <206061@nixpkgs.nixlore.dev>
References: <206061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206061#issuecomment-1352969433
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also here `pkgs/top-level/all-packages.nix`:
```
  tengine = callPackage ../servers/http/tengine {
    openssl = openssl_1_1;
    modules = with nginxModules; [ rtmp dav moreheaders modsecurity-nginx ];
  };

```
