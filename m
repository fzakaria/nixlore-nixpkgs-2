From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: nginx-http3 test
Date: Sun, 01 May 2022 11:14:45 +0000
Message-ID: <169105.c1114206916@nixpkgs.nixlore.dev>
In-Reply-To: <169105@nixpkgs.nixlore.dev>
References: <169105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169105#issuecomment-1114206916
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This variant?
```
  passthru = {
    tests.nginx-http3 = nixosTests.nginx-http3;
    inherit opensslSupport openssl;
  };
```
