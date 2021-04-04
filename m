From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crlfuzz: 1.4.0 -> 1.4.1
Date: Sun, 04 Apr 2021 18:09:22 +0000
Message-ID: <118486.r627561397@nixpkgs.nixlore.dev>
In-Reply-To: <118486@nixpkgs.nixlore.dev>
References: <118486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118486#pullrequestreview-627561397
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/118486#issuecomment-813074856)
- [x] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-118486]$ ./results/crlfuzz/bin/crlfuzz -h

   _____ _____ __    _____             
  |     | __  |  |  |   __|_ _ ___ ___ 
  |   --|    -|  |__|   __| | |- _|- _|
  |_____|__|__|_____|__|  |___|___|___|

      v1.4.0 - @dwisiswant0

[WRN] Use with caution. You are responsible for your actions
[WRN] Developers assume no liability and are not responsible for any misuse or damage.
[...]
```

Change looks good to me. The version was not update in the tool's output.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
