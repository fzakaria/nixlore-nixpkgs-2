From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitleaks: 7.2.0 -> 7.2.2
Date: Mon, 01 Mar 2021 23:13:03 +0000
Message-ID: <114783.c788381915@nixpkgs.nixlore.dev>
In-Reply-To: <114783@nixpkgs.nixlore.dev>
References: <114783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114783#issuecomment-788381915
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With 7.2.0, I noticed that it gives some unhelpful message when you try to ask it what its version is:
```
$ gitleaks --version
Gitleaks uses LDFLAGS to pull most recent version. Build with 'make build' for version
```

Is there a simple change to the nix expression that would fix that?
