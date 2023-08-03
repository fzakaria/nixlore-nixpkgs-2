From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat: add `meta.mainProgram`
Date: Thu, 03 Aug 2023 09:56:55 +0000
Message-ID: <246943.c1663685899@nixpkgs.nixlore.dev>
In-Reply-To: <246943@nixpkgs.nixlore.dev>
References: <246943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246943#issuecomment-1663685899
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > bat: add meta.mainProgram
> 
> What are all the unrelated changes?

Just a minor cleanup, nothing fancy.

- Using `makeBinaryWrapper` because it doesn't create issues on Darwin platform
- Remove the prepending `with lib;` because this is somehow controversial
