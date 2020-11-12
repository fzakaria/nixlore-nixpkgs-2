From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] ant: 1.10.2 -> 1.10.9 [20.03]
Date: Thu, 12 Nov 2020 16:20:40 +0000
Message-ID: <102838.c726182048@nixpkgs.nixlore.dev>
In-Reply-To: <102838@nixpkgs.nixlore.dev>
References: <102838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102838#issuecomment-726182048
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That mentioned commit is a merge commit. If you look at `git log
--graph` you see the following two commits in that branch that was
merged:
```
*   commit d93c4e2f85cefff85d2bc09b696539cfa5189f50
|\  Merge: 9ca1f49410a c7224f12c37
| | Author: Florian Klink <flokli@flokli.de>
| | Date:   Mon Aug 17 00:34:42 2020 +0200
| |
| |     Merge pull request #95600 from dasj19/ant-updates
| |
| |     apache ant: 1.9.6 -> 1.9.15; 1.10.2 -> 1.10.8
| |
| * commit c7224f12c37bc90b452591cd597e1ac8f160d9c9
| | Author: Daniel Șerbănescu <daniel@serbanescu.dk>
| | Date:   Sun Aug 16 17:19:35 2020 +0200
| |
| |     ant: 1.10.2 -> 1.10.8
| |
| * commit 9072b63bcbfbc2033faa7f19de866929cd7ab198
| | Author: Daniel Șerbănescu <daniel@serbanescu.dk>
| | Date:   Sun Aug 16 17:19:01 2020 +0200
| |
| |     ant: 1.9.6 -> 1.9.15
| |
```
You should pick each of them (in order) individually instead of trying
to pick the merge commit.

On 17:34 11.11.20, Redvers Davies wrote:
> This is my problem... I can't cherry pick these:
>
> ```
> commit d93c4e2f85cefff85d2bc09b696539cfa5189f50
> Merge: 9ca1f49410a c7224f12c37
> Author: Florian Klink <flokli@flokli.de>
> Date:   Mon Aug 17 00:34:42 2020 +0200
> 
>     Merge pull request #95600 from dasj19/ant-updates
>     
>     apache ant: 1.9.6 -> 1.9.15; 1.10.2 -> 1.10.8
> ```
>
> More than one update in that commit.
>
> --
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/102838#issuecomment-725770619
