From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termusic: 0.7.8 -> 0.7.9
Date: Thu, 23 Feb 2023 18:03:05 +0000
Message-ID: <217429.c1442208610@nixpkgs.nixlore.dev>
In-Reply-To: <217429@nixpkgs.nixlore.dev>
References: <217429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217429#issuecomment-1442208610
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, unfortunately:
> 
> ```
> $ result/bin/termusic   
> thread 'main' panicked at 'called `Option::unwrap()` on a `None` value', src/config/mod.rs:65:24
> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
> ```
> 
> However, as the previous update has been on master for a month, I assume that most users do not have the problem. Do you think I should merge this one?

I think if you're having issues and there's a patch, perhaps include the patch for now? Just to be sure that it's usable for everyone. :)

Does that work for you?
