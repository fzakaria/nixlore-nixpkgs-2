From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiohomekit: init at 0.2.60
Date: Wed, 06 Jan 2021 07:23:26 +0000
Message-ID: <108505.r562372957@nixpkgs.nixlore.dev>
In-Reply-To: <108505@nixpkgs.nixlore.dev>
References: <108505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108505#pullrequestreview-562372957
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks good on 3.7 and 3.8, broken on 3.9 due to

```
error: astroid-2.4.2 not supported for interpreter python3.9
```

They added tests for 3.9 in https://github.com/PyCQA/astroid/commit/11ecc089c148dcf22edb6ce28087ca26f7fc6245, so here's hoping.+

Anyway, you seem to be missing the component-packages change.
