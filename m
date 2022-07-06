From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.yq: 2.14.0 -> 3.0.2
Date: Wed, 06 Jul 2022 00:38:49 +0000
Message-ID: <180292.r1029349814@nixpkgs.nixlore.dev>
In-Reply-To: <180292@nixpkgs.nixlore.dev>
References: <180292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180292#pullrequestreview-1029349814
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 180292` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- stubby

  2 packages built:

- yq (python310Packages.yq)
- python39Packages.yq
```
echo 'foo: 0' | yq
{
  "foo": 0
}
```
Potential compatibility break in yq 3.0:
> yq now uses the YAML 1.2 grammar when parsing and rendering YAML documents. This means bare literals like “on”, “no”, and “12:34:56” are interpreted as strings. (Fix interrupted release)

Reviewed-by: viraptor <viraptor@users.noreply.github.com>
