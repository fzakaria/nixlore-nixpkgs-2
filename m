From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linx-server: init at unstable-2021-12-24
Date: Tue, 29 Nov 2022 01:01:53 +0000
Message-ID: <202978.c1329940377@nixpkgs.nixlore.dev>
In-Reply-To: <202978@nixpkgs.nixlore.dev>
References: <202978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202978#issuecomment-1329940377
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests fail due to nix store timestampts I would guess:

``` 
    server_test.go:499: File expiry is not 1669604756 but 0
--- FAIL: TestPostJSONUploadMaxExpiry (0.00s)
```
