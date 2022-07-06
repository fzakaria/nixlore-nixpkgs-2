From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mu: 1.8.3 -> 1.8.5
Date: Wed, 06 Jul 2022 09:56:58 +0000
Message-ID: <180331.r1029826588@nixpkgs.nixlore.dev>
In-Reply-To: <180331@nixpkgs.nixlore.dev>
References: <180331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180331#pullrequestreview-1029826588
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

You can add:
```
  passthru.updateScript = nix-update-script {
    attrPath = pname;
  };
```
for automatic updates in the future.

Result of `nixpkgs-review pr 180331` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- lbdb
- mu

Reviewed-by: viraptor <viraptor@users.noreply.github.com>
