From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.qtah*: Fix build and mark as unbroken
Date: Sat, 13 Mar 2021 11:49:59 +0000
Message-ID: <114791.c798229542@nixpkgs.nixlore.dev>
In-Reply-To: <114791@nixpkgs.nixlore.dev>
References: <114791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114791#issuecomment-798229542
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried using `buildTools` in place of `nativeBuildDepends` and build faild for me with the same error as it does now in master:

```
Error: wrapQtAppsHook is not used, and dontWrapQtApps is not set.
```

It seems `buildtools` not a way to satisfy the assertion.

I'm going to keep this as is and rebase it so it can be merged as it seems there is no better approach.
