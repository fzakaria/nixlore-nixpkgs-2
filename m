From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autoPatchelfHook does not understand dlopen()
Date: Sat, 15 Apr 2023 18:20:06 +0000
Message-ID: <225963.c1509920631@nixpkgs.nixlore.dev>
In-Reply-To: <225963@nixpkgs.nixlore.dev>
References: <225963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225963#issuecomment-1509920631
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but I'm not very sure about it. I mean, e.g. people may get burned in case they use a different stdenv for that derivation.

~That's what `finalAttrs` is for!~  Edit: sorry, didn't realize this was a `setupHook`.

Working on it.
