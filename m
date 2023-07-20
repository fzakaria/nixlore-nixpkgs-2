From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deltachat-desktop: remove noop override
Date: Thu, 20 Jul 2023 19:54:53 +0000
Message-ID: <239666.c1644515111@nixpkgs.nixlore.dev>
In-Reply-To: <239666@nixpkgs.nixlore.dev>
References: <239666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239666#issuecomment-1644515111
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why was my review not requested???

Sorry about that, I thought the change was trivial enough and there were 0 rebuilds.

However, I still don't think keeping the patch makes sense in this case, since `libdeltachat` is only consumed by `deltachat-desktop` and `kdeltachat`, and we are having to ship a very large Cargo.lock for this.

Also, the build failure could have been mitigated if anyone ran nixpkgs-review on #242425
