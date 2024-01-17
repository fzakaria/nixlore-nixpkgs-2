From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Kdenlive/mlt: enable glaxnimate to add vectorial animations
Date: Wed, 17 Jan 2024 09:34:24 +0000
Message-ID: <209941.c1895428905@nixpkgs.nixlore.dev>
In-Reply-To: <209941@nixpkgs.nixlore.dev>
References: <209941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209941#issuecomment-1895428905
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is something wrong with the build: 

```
building '/nix/store/qw3y9318g1v0i0s8x90dav38ijg4qva6-mlt-7.22.0.drv'...
Running phase: qtPreHook
Error: wrapQtAppsHook is not used, and dontWrapQtApps is not set.
error: builder for '/nix/store/qw3y9318g1v0i0s8x90dav38ijg4qva6-mlt-7.22.0.drv' failed with exit code 1;
       last 2 log lines:
       > Running phase: qtPreHook
       > Error: wrapQtAppsHook is not used, and dontWrapQtApps is not set.
```

https://github.com/NixOS/nixpkgs/pull/209941/checks?check_run_id=20524628144

I can reproduce the build error locally.
