From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages: Updates Elm node packages to latest versions.
Date: Tue, 26 Jan 2021 14:19:29 +0000
Message-ID: <110845.c767571655@nixpkgs.nixlore.dev>
In-Reply-To: <110845@nixpkgs.nixlore.dev>
References: <110845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110845#issuecomment-767571655
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems will require some manual work:

```
error: build of '/nix/store/xgs51zcl385jpgl0gjax43kmapcpxvdl-node_elm-review-2.4.0.drv' failed
```

There is also this PR in progress https://github.com/NixOS/nixpkgs/pull/110813#pullrequestreview-575830796 which will allow us to reuse node-env.nix. I don't think this upgrade is necessarily blocked by that.

a. You can fix the build of elm-review
b. If you don't want to spend time on this you can close the PR and I'll open new one myself once #110813 is in
