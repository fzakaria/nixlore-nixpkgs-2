From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: add disableNagMessage
Date: Thu, 11 Feb 2021 17:57:15 +0000
Message-ID: <110633.c777678830@nixpkgs.nixlore.dev>
In-Reply-To: <110633@nixpkgs.nixlore.dev>
References: <110633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110633#issuecomment-777678830
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If the user by default is presented with the citation notice, it is fine.
> 
> So I guess this goes against disabling the nag message by default, per the author’s (@ole-tange) request.

My impression is that this patch is in accordance to the author's request. By default, the package will present the citation message. Only by specifically installing parallel-full and overriding the default `willCite` option will the message be silenced. This is a similar level of action as a script to run `touch ~/.parallel/will-cite` or to alias parallel. This would only be done by someone who is already familiar with the requests and understands what that option means. It is also similar to our policy with config.allowUnfree or CUDA support in various packages.

I also want to note that I do not particularly believe this proposal is necessary [I am starting to think it would be convenient in certain automation scenarios], but it is a compromise between various positions.
