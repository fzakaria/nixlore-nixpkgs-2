From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cryptpad: 3.20.1 -> 4.9.0
Date: Mon, 09 Aug 2021 02:38:00 +0000
Message-ID: <133202.c894916239@nixpkgs.nixlore.dev>
In-Reply-To: <133202@nixpkgs.nixlore.dev>
References: <133202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133202#issuecomment-894916239
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the top level in all-packages it should be 
```
  cryptpad = callPackage ../servers/web-apps/cryptpad {
    nodejs = nodejs-12_x;
  };
```
