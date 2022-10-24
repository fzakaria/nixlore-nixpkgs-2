From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: enable amd_pstate
Date: Mon, 24 Oct 2022 09:37:55 +0000
Message-ID: <197295.c1288738487@nixpkgs.nixlore.dev>
In-Reply-To: <197295@nixpkgs.nixlore.dev>
References: <197295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197295#issuecomment-1288738487
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am still pretty sure this isn't strictly necessary, though I don't necessarily object to making it more explicit either. Here is the latest unstable:

```
~ 
❯ zcat /proc/config.gz | grep -i amd_pstate
CONFIG_X86_AMD_PSTATE=m

~ 
❯ lsmod | grep -i amd_pstate
amd_pstate             20480  0

~ 
❯ uname -a
Linux sayaka 6.0.3 #1-NixOS SMP PREEMPT_DYNAMIC Fri Oct 21 10:39:29 UTC 2022 x86_64 GNU/Linux
```
