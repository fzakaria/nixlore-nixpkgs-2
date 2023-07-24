From: "takeda" <takeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3: fix overriding of interpreters, closes #163639
Date: Mon, 24 Jul 2023 04:39:27 +0000
Message-ID: <169475.c1647195525@nixpkgs.nixlore.dev>
In-Reply-To: <169475@nixpkgs.nixlore.dev>
References: <169475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169475#issuecomment-1647195525
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I'm also seeing it once again:

```
Found duplicated packages in closure for dependency 'cffi':
  cffi 1.15.1 (/nix/store/p8kj8w41hsqcs48l4bqwhw8mzwlj449s-python3.11-cffi-1.15.1/lib/python3.11/site-packages)
  cffi 1.15.1 (/nix/store/fxm8r4p3p6kv5rky6sfpbkknq9gcfkf2-python3.11-cffi-1.15.1/lib/python3.11/site-packages)
Found duplicated packages in closure for dependency 'pycparser':
  pycparser 2.21 (/nix/store/vvjz5fbi04cd9q1nnmvc76hrcy8s64g3-python3.11-pycparser-2.21/lib/python3.11/site-packages)
  pycparser 2.21 (/nix/store/9dbwyd7h1y1f0d37zhlrllannkqlmfdi-python3.11-pycparser-2.21/lib/python3.11/site-packages)
```
