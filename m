From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: rename & expose builders
Date: Thu, 27 Apr 2023 14:20:11 +0000
Message-ID: <228467.r1404178251@nixpkgs.nixlore.dev>
In-Reply-To: <228467@nixpkgs.nixlore.dev>
References: <228467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228467#pullrequestreview-1404178251
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea, but I'm not too keen on the naming here. The hierarchy is not clear from the names alone - which function builds on which? If anything, I'd guess the opposite of what's actually happening.

Additionally, why should `mkFlutter` generate the SDK source URL while `mkFlutterWithDart` does not?

Maybe something along the lines of `mkFlutter` and `mkGoogleFlutter` instead?
