From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Status of packaging the Deepin Desktop Environment (DDE)
Date: Fri, 07 Aug 2020 18:42:00 +0000
Message-ID: <94870.c670655783@nixpkgs.nixlore.dev>
In-Reply-To: <94870@nixpkgs.nixlore.dev>
References: <94870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94870#issuecomment-670655783
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I didn't read closely this point

> Recently upstream released applications (like deepin-terminal, deepin-editor, etc.) do not run well outside of DDE anymore.

Yeah, I think I have an idea as to what the issue there is, but it sounds like it would be better to just remove them entirely.
As I understand it, you maintain actually a large amount of DE related infrastructure in nixpkgs, so I think it would probably the best choice for you to drop this particular project in its entirety.
