From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkcut: 2.1.2 -> 2.1.3
Date: Fri, 11 Dec 2020 08:53:53 +0000
Message-ID: <106433.c743062892@nixpkgs.nixlore.dev>
In-Reply-To: <106433@nixpkgs.nixlore.dev>
References: <106433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106433#issuecomment-743062892
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > That's a failure with an upstream dependency (smesh) unrelated to this PR AFAICS.
> 
> Can you mark it broken on darwin?

I'm pretty sure this problem already exists on master, right? Since it is unrelated to this PR I'd prefer not to mark it broken on this PR. That said, perhaps we can do even better: #106641 (tested compiling with clang on linux, I don't have a darwin machine)
