From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tanka: init at 0.10.0
Date: Thu, 18 Jun 2020 10:12:07 +0000
Message-ID: <90724.c645922882@nixpkgs.nixlore.dev>
In-Reply-To: <90724@nixpkgs.nixlore.dev>
References: <90724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90724#issuecomment-645922882
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your contribution! Please make sure to read https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md; it's really not long! In particular, your commit and the title of this pull request should be formatted like:

```
tanka: init at 0.10.0
```

The other thing is I'm not sure it's such a good idea to lock all the dependencies, but maybe that's for someone more familiar with Go to decide. Does the package not build if you exclude them?
