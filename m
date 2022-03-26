From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd-autopilot: init at 0.2.30
Date: Sat, 26 Mar 2022 20:56:09 +0000
Message-ID: <147388.c1079773205@nixpkgs.nixlore.dev>
In-Reply-To: <147388@nixpkgs.nixlore.dev>
References: <147388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147388#issuecomment-1079773205
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Unfortunately an empty vendor sha doesn't work.
> > Let me try to find the offending library, maybe we can fix it upstream.
> 
> I would highly prefer that over the if else. Maybe proxyVendor already helps?

Reading the expression for Go this maybe the case...

But how it works? We put a SHA that's working for Linux and it does magic?
