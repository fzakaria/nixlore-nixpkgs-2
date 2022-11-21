From: "somasis" <somasis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets: install man pages
Date: Mon, 21 Nov 2022 19:53:30 +0000
Message-ID: <202233.c1322569595@nixpkgs.nixlore.dev>
In-Reply-To: <202233@nixpkgs.nixlore.dev>
References: <202233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202233#issuecomment-1322569595
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Add a `doc` and `man` output, so they don't land in `out`.

I mistyped in the PR description and said "a `doc` and `html` output", the change actually contains a `doc` and `man` output.

```nix
outputs = [ "out" "doc" "man" ];
```

Is this not the correct way to do that?
