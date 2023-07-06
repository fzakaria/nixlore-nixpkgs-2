From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Thu, 06 Jul 2023 21:46:11 +0000
Message-ID: <241741.c1624348462@nixpkgs.nixlore.dev>
In-Reply-To: <241741@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#issuecomment-1624348462
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Now as for the *Phase variables - those don't currently don't compose at all because of the runHook invocations. You can't just append to them as that would effectively cause the post hook to run in the middle of the phase.
> 
> @roberth Should I remove the hook invocations then?

The hook invocations should be included in the phase variables. I mentioned this as a motivation for the issue I linked, not something that should be done now. It would only apply to the hypothetical *Commands variables; not to *Phase. So you can keep them.
