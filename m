From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] XMonad: enable configured recompile
Date: Thu, 20 Jan 2022 10:42:21 +0000
Message-ID: <155478.c1017346152@nixpkgs.nixlore.dev>
In-Reply-To: <155478@nixpkgs.nixlore.dev>
References: <155478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155478#issuecomment-1017346152
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope these `sleeps` aren't too strict on really congested build machines, if this starts failing we could do `machine.wait_until_succeeds`/-`fails`,
