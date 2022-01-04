From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh_hpn: 8.4p1 -> 8.8p1
Date: Tue, 04 Jan 2022 20:19:21 +0000
Message-ID: <153475.r843968796@nixpkgs.nixlore.dev>
In-Reply-To: <153475@nixpkgs.nixlore.dev>
References: <153475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153475#pullrequestreview-843968796
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I am still somwhat unsure about the methodology. For example, https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=254389#c3 says:

> As for HPN option, I updated extra-patch-hpn so at least it can be applied cleanly. But I couldn't fix the build error that caused by `datafellows` variable in hpn_options_init() function.

and

https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=254389#c5 says:

> One more comment about extra-patch-hpn. There is non-trivial change about compat.c and I'm not fully sure if it is proper. So please double-check it.

and there were no replies to those specific points.

So that doesn't inspire great confidence, nor does the fact that there are multiple patch sets flying around maintained by various authors instead of there being one repo in which this works is cleanly managed.

But I'm not sure what else we could do here.

So I guess I approve of the approach, but I cannot speak to whether using this patch set is better/safer or not than from the other repo. At least it would compile with current OpenSSH.

Reviewed-by: nh2 <nh2@users.noreply.github.com>
