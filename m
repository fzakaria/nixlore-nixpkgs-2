From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosign: 1.2.0 -> 1.2.1
Date: Tue, 21 Sep 2021 09:00:55 +0000
Message-ID: <138781.r759484185@nixpkgs.nixlore.dev>
In-Reply-To: <138781@nixpkgs.nixlore.dev>
References: <138781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138781#pullrequestreview-759484185
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/138781#issuecomment-923777525)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-138781]$ ./results/cosign/bin/cosign version
GitVersion:    (devel)
GitCommit:     unknown
GitTreeState:  unknown
[...]
```

Change looks good to me. The `ldflags` no longer set the version. Not sure if that's a new issue.
