From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.functorch: init at 0.1.1
Date: Thu, 26 May 2022 21:15:09 +0000
Message-ID: <174248.c1139064585@nixpkgs.nixlore.dev>
In-Reply-To: <174248@nixpkgs.nixlore.dev>
References: <174248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174248#issuecomment-1139064585
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not particularly clean, but:

```nix
  preCheck = ''
    rm -rf functorch
  '';
```
