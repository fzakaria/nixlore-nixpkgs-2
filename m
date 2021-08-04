From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing erlang native interface
Date: Wed, 04 Aug 2021 17:31:53 +0000
Message-ID: <132572.c892841268@nixpkgs.nixlore.dev>
In-Reply-To: <132572@nixpkgs.nixlore.dev>
References: <132572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132572#issuecomment-892841268
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found this:
http://erlang.org/doc/apps/erl_interface/notes.html#erl_interface-3.13.2.1
> The old legacy erl_interface library (functions with prefix erl_) is deprecated as of OTP 22, and will be removed in OTP 23. This does not apply to the ei library. Reasonably new gcc compilers will issue deprecation warnings. In order to disable these warnings, define the macro EI_NO_DEPR_WARN.

As @happysalada mentioned it has been removed so I think the only solution is to update these dependencies. I'll close this since it doesn't seem to be a nixpkgs issue.
