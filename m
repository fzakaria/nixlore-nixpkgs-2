From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Notifications and other popups are treated like "normal" windows on Plasma Wayland
Date: Sun, 26 Sep 2021 18:40:12 +0000
Message-ID: <118650.c927351022@nixpkgs.nixlore.dev>
In-Reply-To: <118650@nixpkgs.nixlore.dev>
References: <118650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118650#issuecomment-927351022
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@CertainLach do you have a good enough mental model of what is happening to know if, instead of (ab)using the environment through tons of wrappers, we'd instead [allow loading Qt plugins for all dependencies intrinsically regardless of the environment](https://github.com/NixOS/nixpkgs/pull/44047)?

Note that I'm not talking about "unwrapping" the name of `/proc/self/exe`. I'm talking about the general idea of making Qt aware of library paths through a declarative and pure (enough?) method that does not rely on an unreliable method like the environment and wrappers.

I still think that using wrappers and the environment is the worst misfeature in NixOS integration we're still doing. (Not specific to Qt.)
