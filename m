From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starboard: 0.9.1 -> 0.9.2
Date: Mon, 15 Feb 2021 11:16:24 +0000
Message-ID: <113182.r590382672@nixpkgs.nixlore.dev>
In-Reply-To: <113182@nixpkgs.nixlore.dev>
References: <113182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113182#pullrequestreview-590382672
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Change log: https://github.com/aquasecurity/starboard/releases/tag/v0.9.2

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/113182#issuecomment-779150124)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-113182]$ ./results/starboard/bin/starboard version
Starboard Version: {Version:v0.9.2 Commit:none Date:unknown}
...ew/pr-113182]$ ./results/starboard/bin/starboard
Kubernetes-native security toolkit

Usage:
  starboard [command]

Available Commands:
  cleanup     Delete Kubernetes resources created by Starboard
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
