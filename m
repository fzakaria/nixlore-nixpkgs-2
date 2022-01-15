From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nsync: init at 1.24.0
Date: Sat, 15 Jan 2022 08:12:49 +0000
Message-ID: <155042.c1013641130@nixpkgs.nixlore.dev>
In-Reply-To: <155042@nixpkgs.nixlore.dev>
References: <155042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155042#issuecomment-1013641130
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff LGTM, [fails to build on darwin](https://logs.nix.ci/?key=nixos/nixpkgs.155042&attempt_id=e81574f9-aacc-45ac-8816-e34cf7881ee3):

```
mkdir: cannot create directory 'build': File exists
```

Can you look into it (maybe case-insensitivity issue?) or disable the failing platform?
