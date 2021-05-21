From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixFlakes: enable flakes
Date: Fri, 21 May 2021 13:14:41 +0000
Message-ID: <120141.c845942019@nixpkgs.nixlore.dev>
In-Reply-To: <120141@nixpkgs.nixlore.dev>
References: <120141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120141#issuecomment-845942019
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DavHau Yes, exactly. Experimental doesn't mean unusable.

@blaggacao 

> In reality, people that want to use it only had been bothered by a very bad UX to enable it. 

Is it very bad UX? You add a line to a configuration file or set a flag on the command line. This seems pretty similar to how you enable experimental features in rustc, for instance.

> I agree, a CLI warning that an experimental feature is being used would ensure that no user is lead into false assumptions.

That's possible, but warnings would be annoyingly spammy. I don't have to be reminded on every invocation that I enabled an experimental feature.
