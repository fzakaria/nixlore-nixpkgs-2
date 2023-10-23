From: "Trundle" <Trundle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumiPackages.pulumi-hcloud: init at 1.20.4
Date: Mon, 23 Oct 2023 10:55:59 +0000
Message-ID: <257331.r1692244821@nixpkgs.nixlore.dev>
In-Reply-To: <257331@nixpkgs.nixlore.dev>
References: <257331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257331#pullrequestreview-1692244821
X-GitHub-Login: Trundle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The changes look good and it builds on `x86_64-linux`, I didn't test the plugin though.

You could also add the Python package to `pkgs/top-level/python-packages.nix`, for Pulumi stacks in Python:

```
pulumi-hcloud = pkgs.pulumiPackages.pulumi-hcloud.sdks.python;
```

Reviewed-by: Trundle <Trundle@users.noreply.github.com>
