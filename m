From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: `overridePythonAttrs` should support `final: prev:` style overrides
Date: Mon, 12 Jan 2026 07:05:34 +0000
Message-ID: <258246.c3737152205@nixpkgs.nixlore.dev>
In-Reply-To: <258246@nixpkgs.nixlore.dev>
References: <258246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258246#issuecomment-3737152205
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Personally, I don't see the two ideas as mutually exclusive; we could add fixpoint-arg support now and still deprecate the function later, if we wanted to.
> -- https://github.com/NixOS/nixpkgs/pull/477149#discussion_r2668176529

Now I agree with @MattSturgeon that adding `finalAttrs` support to `overridePythonAttrs` does not contradict the effort to deprecate it.

I opened PR #479258 to ship this feature.
