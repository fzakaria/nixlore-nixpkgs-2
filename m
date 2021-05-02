From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pytmx: 3.24.0 -> 3.25.0
Date: Sun, 02 May 2021 11:15:36 +0000
Message-ID: <121485.r649905305@nixpkgs.nixlore.dev>
In-Reply-To: <121485@nixpkgs.nixlore.dev>
References: <121485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121485#pullrequestreview-649905305
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

License should be `lgpl3Plus`.

Would be nice:
```nix
pythonImportsCheck = [
  "pytmx.pytmx"
  "pytmx.util_pygame"
  "pytmx.util_pyglet"
  "pytmx.util_pysdl2"
];
```
