From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build the large Terminus font into the kernel
Date: Sun, 22 Jan 2023 14:07:38 +0000
Message-ID: <210205.c1399498124@nixpkgs.nixlore.dev>
In-Reply-To: <210205@nixpkgs.nixlore.dev>
References: <210205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210205#issuecomment-1399498124
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think there's too much personal preference and hardware-dependence involved here for this to satisfy everyone.
> The initial goal of this PR was to improve on the defaults, especially considering the current setup is unreliable.

I agree. I'm fine with including fonts in the kernel. 

I just want to clarify that, in the PR description,
> so the hidpi module now relies on that rather than the flaky userspace setting.

The in-kernel hidpi heuristic cannot cover the use case of userspace custom font. It's like a more usable *fallback*, but not a better or more solid *solution*.
