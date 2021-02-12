From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers: remove andreabedini
Date: Fri, 12 Feb 2021 06:52:49 +0000
Message-ID: <112863.c778014451@nixpkgs.nixlore.dev>
In-Reply-To: <112863@nixpkgs.nixlore.dev>
References: <112863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112863#issuecomment-778014451
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit messages need to adhere to a common style. They would be:
```
aws-sam-cli: remove andreabedini from maintainers
aws-sam-translator: andreabedini from maintainers
maintainers: remove andreabedini
```

The order here is important too, since you can only remove yourself from the maintainer list once you are no longer listed in any pkgs.

> There are not other maintainers for aws-sam-translator is that going to be a problem?

Not really, all that means is that if it ever breaks and no one wants to deal with the breakage the package will be removed. Not an issue :)
