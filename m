From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hikari: init at 2.0.0.dev124
Date: Thu, 18 May 2023 08:44:08 +0000
Message-ID: <232557.r1432295228@nixpkgs.nixlore.dev>
In-Reply-To: <232557@nixpkgs.nixlore.dev>
References: <232557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232557#pullrequestreview-1432295228
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You should also add 

```nix
pythonImportChecks = [ "hikari" ];
```
and might want to add

```nix
disabled = pythonOlder "3.X";
```
