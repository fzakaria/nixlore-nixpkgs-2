From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdu: 2.3.0 -> 3.0.0
Date: Sat, 16 Jan 2021 09:41:27 +0000
Message-ID: <109491.r569831373@nixpkgs.nixlore.dev>
In-Reply-To: <109491@nixpkgs.nixlore.dev>
References: <109491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109491#pullrequestreview-569831373
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/109491#issuecomment-761532391)
- [ ] all depending packages build
- [x] executables tested on x86_64

```bash
w/pr-109491/results]$ ./gdu/bin/gdu -v
Version:	 3.0.0
Built time:	 
Built user:	 
```

I'm not sure about the guidelines in regard of additional details in the output which are set by the build system. Perhaps we could set the time to the current day or add a timestamp and set `User` to `Nix Build System` or so.

Otherwise, looks good to me.
