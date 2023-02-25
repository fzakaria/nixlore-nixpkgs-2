From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build Electron from source
Date: Sat, 25 Feb 2023 18:38:45 +0000
Message-ID: <207766.c1445178277@nixpkgs.nixlore.dev>
In-Reply-To: <207766@nixpkgs.nixlore.dev>
References: <207766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207766#issuecomment-1445178277
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't thing we should be messing with `electron` packages at this stage.

Let's make the `electron-oss` package first (containing electron build from source).
And only after testing we can rename `electron` to `electron-bin` and  alias `electron-oss` to `electron` in another PR.
