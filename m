From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] libgit2: 1.3.0 -> 1.4.0
Date: Tue, 15 Feb 2022 21:54:28 +0000
Message-ID: <160149.c1040833917@nixpkgs.nixlore.dev>
In-Reply-To: <160149@nixpkgs.nixlore.dev>
References: <160149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160149#issuecomment-1040833917
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:

```
builder for '/nix/store/4wr9gfm5gz6j6v1nk3pc7pmb4prggpjf-turbogit-3.1.1.drv' failed with exit code 1; last 10 log lines:
  golang.org/x/oauth2/internal
  github.com/hashicorp/go-retryablehttp
  golang.org/x/oauth2
  github.com/libgit2/git2go/v33
  github.com/xanzy/go-gitlab
  # github.com/libgit2/git2go/v33
  vendor/github.com/libgit2/git2go/v33/Build_system_dynamic.go:12:3: error: "Invalid libgit2 version; this git2go supports libgit2 between v1.3.0 and v1.3.0"
  # error "Invalid libgit2 version; this git2go supports libgit2 between v1.3.0 and v1.3.0"
    ^
  1 error generated.
```
