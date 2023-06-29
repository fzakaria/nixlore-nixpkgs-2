From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.05] NetBox: 3.5.0 -> 3.5.3
Date: Thu, 29 Jun 2023 14:05:52 +0000
Message-ID: <238074.c1613245190@nixpkgs.nixlore.dev>
In-Reply-To: <238074@nixpkgs.nixlore.dev>
References: <238074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238074#issuecomment-1613245190
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested by running this on my test NetBox instance (with quite a bit of objects in the database):

```
nixos-rebuild test --override-input nixpkgs 'github:NixOS/nixpkgs/pull/238074/head'
```

Migration went fine, NetBox is running fine and the tests passes. I think we're good to go.
