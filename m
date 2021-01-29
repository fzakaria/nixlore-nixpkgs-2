From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffuf: 1.1.0 -> 1.2.1
Date: Fri, 29 Jan 2021 08:00:17 +0000
Message-ID: <111088.r579015377@nixpkgs.nixlore.dev>
In-Reply-To: <111088@nixpkgs.nixlore.dev>
References: <111088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111088#pullrequestreview-579015377
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/111088#issuecomment-769644496)
- [ ] all depending packages build
- [x] executables tested on x86_64

```bash
...ew/pr-111088]$ ./results/ffuf/bin/ffuf -h
Fuzz Faster U Fool - v1.2.1

HTTP OPTIONS:
  -H               Header `"Name: Value"`, separated by colon. Multiple -H flags are accepted.
  -X               HTTP method to use
[...]
```

Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
