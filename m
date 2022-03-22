From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torchvision-bin: 0.11.1 -> 0.12.0
Date: Tue, 22 Mar 2022 18:18:21 +0000
Message-ID: <165284.c1075471480@nixpkgs.nixlore.dev>
In-Reply-To: <165284@nixpkgs.nixlore.dev>
References: <165284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165284#issuecomment-1075471480
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a build error:
```
       > ERROR: Could not find a version that satisfies the requirement torch==1.11.0 (from torchvision) (from versions: none)
       > ERROR: No matching distribution found for torch==1.11.0
```
This ought to be fixed once staging is merged into master. I'm also seeing that https://github.com/NixOS/nixpkgs/pull/164712/commits/6057e711b23945f2fb126f2852a31bf8491b8086 was added to https://github.com/NixOS/nixpkgs/pull/164712. Do you want to update `torchvision-bin` in that PR instead?
