From: "ivanbrennan" <ivanbrennan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] XMonad: enable configured recompile
Date: Thu, 20 Jan 2022 14:36:17 +0000
Message-ID: <155478.c1017573651@nixpkgs.nixlore.dev>
In-Reply-To: <155478@nixpkgs.nixlore.dev>
References: <155478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155478#issuecomment-1017573651
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I hope these `sleeps` aren't too strict on really congested build machines, if this starts failing we could do `machine.wait_until_succeeds`/-`fails`,

@Synthetica9 Good point. I'll make a followup PR to clean these `sleep`s up.
