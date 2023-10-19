From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yunfaavatar: init at 0.2.0
Date: Thu, 19 Oct 2023 13:40:41 +0000
Message-ID: <255688.c1771014538@nixpkgs.nixlore.dev>
In-Reply-To: <255688@nixpkgs.nixlore.dev>
References: <255688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255688#issuecomment-1771014538
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You might want to put that stuff into `$out/lib` then, and please make sure the package actually works this time - or, even better, add a simple test so it keeps being checked in the future.

I did as you said, but `wrapProgram $out/bin` doesn't work because `$out/bin/yunfaavatar` is a symbolic of `$out/lib/yunfaavatar`. everything works for me now
