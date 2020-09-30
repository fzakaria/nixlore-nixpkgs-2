From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Baloo on plasma5 indexes /nix and exclude list is not preserved
Date: Wed, 30 Sep 2020 14:57:26 +0000
Message-ID: <99120.c701445644@nixpkgs.nixlore.dev>
In-Reply-To: <99120@nixpkgs.nixlore.dev>
References: <99120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99120#issuecomment-701445644
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this bug: https://bugs.kde.org/show_bug.cgi?id=417127

I tried commands:

```
balooctl config add excludeFolders /nix/
balooctl config ls excludeFolders
```

and this showed that the configuration was not updated.

I don't know why we don't have the patch for this issue.
