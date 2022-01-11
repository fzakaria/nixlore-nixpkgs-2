From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] staging-next: 21.11 iteration 5 - 2022-01-11
Date: Tue, 11 Jan 2022 10:20:21 +0000
Message-ID: <154489.c1009813032@nixpkgs.nixlore.dev>
In-Reply-To: <154489@nixpkgs.nixlore.dev>
References: <154489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154489#issuecomment-1009813032
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unstable currently fails to evaluate with:

```
in job ‘unstable’:
error: unsupported libc for bootstrap tools
```

I'm pretty sure I am to blame for this and will look into it.

I also noticed that `x86_64-darwin` is disabled for the jobset at the moment, we may want to flick that back on?
