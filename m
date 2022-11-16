From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustBuildCrate: properly handle cargo env pragmas with spaces
Date: Wed, 16 Nov 2022 11:04:32 +0000
Message-ID: <199300.c1316817032@nixpkgs.nixlore.dev>
In-Reply-To: <199300@nixpkgs.nixlore.dev>
References: <199300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199300#issuecomment-1316817032
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As another data point, we've been running it for 2 weeks on a medium(?) size workspace:

```
[nix-develop]$ cargo tree | wc -l
2958
```

No issues.
