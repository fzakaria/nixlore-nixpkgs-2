From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vector: add `package` Option
Date: Thu, 11 May 2023 15:49:11 +0000
Message-ID: <231096.c1544240566@nixpkgs.nixlore.dev>
In-Reply-To: <231096@nixpkgs.nixlore.dev>
References: <231096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231096#issuecomment-1544240566
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I understood your comments, once I found the documentation. Or rather found the comments in `nixpkgs` directly, as I couldn't seem to find the `getExe` documentation.

Yeah, I am not aware of any official documentation of nixpkgs' `lib.*` functions besides the comments above each function.

E.g. https://github.com/NixOS/nixpkgs/blob/897876e4c484f1e8f92009fd11b7d988a121a4e7/lib/meta.nix#L135-L147

But there are some community projects, like https://noogle.dev/ and https://teu5us.github.io/nix-lib.html#lib.meta.getexe, that parse those comments for the time being :)
Probably won't change any time soon.

> The flakey tests were actually the main reason why I wanted this option, as `vector` was frequently failing in CI...

Nixpkgs ofborg/hydra CI or your own?


> Ah, yes. I missed that part. I will do it better next time. :)

No worries :)
(At least from me.)

> Does this mean that I shouldn't have force pushed?

No no, all good.
I just wanted to acknowledge that you did the right thing despite the rather complex and confusing/unusual guidelines :)



> If yes, than I can also fix the commit message if you don't mind running CI yet again :sweat_smile:

IMHO, you don't _need_ to fix your commit message. But if you want, sure, go ahead :)
You can also trigger ofborg yourself.
See https://github.com/NixOS/ofborg#commands
Or just copy the `@ofborg test vector` I commented above
