From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 29.0.1 -> 29.1.0
Date: Sun, 07 Mar 2021 20:49:00 +0000
Message-ID: <115352.c792350155@nixpkgs.nixlore.dev>
In-Reply-To: <115352@nixpkgs.nixlore.dev>
References: <115352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115352#issuecomment-792350155
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

palemoon could use some split output:

```
palemoon: Ask if output path include (38.8M) could be split with outputs = [ ... "dev" ];
palemoon: Ask if output path lib (166.9M) could be split with outputs = [ ... "lib" ];
```
