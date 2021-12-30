From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwayland: declare proper `app_id` for wrapped executables
Date: Thu, 30 Dec 2021 22:33:34 +0000
Message-ID: <150262.c1003201434@nixpkgs.nixlore.dev>
In-Reply-To: <150262@nixpkgs.nixlore.dev>
References: <150262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150262#issuecomment-1003201434
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My suggestion was more about *starting to think about that*, but yes.

Using a unified implementation would be safer against "drift" if for some reason there was any difference in the actual behaviour of the different implementations.

I don't really know what the proper way forward would be, though.

* * *

By the way, assuming this current change fixes things, I don't mind it being merged, and ear-marked for future unification. Don't block improving support for Qt things under wayland on ideal implementation!
