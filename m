From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: INI format doesn't support nested sections
Date: Sat, 29 Oct 2022 18:26:41 +0000
Message-ID: <197598.c1295928043@nixpkgs.nixlore.dev>
In-Reply-To: <197598@nixpkgs.nixlore.dev>
References: <197598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197598#issuecomment-1295928043
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be in favor of adding support for this, right now nested attributes don't work at all so there's no risk of compatibility breakage. There's also a strong case to be made that if someone asks for `settings.foo.bar.val = 42;` they do in fact mean `[foo.bar] val = 42` -- it's IMO hard to think of another way this could work.

@infinisil thoughts? Or feel free to point someone else from the nixpkgs architecture team at this bug so we can get some kind of consensus on what's the desired behavior here.
