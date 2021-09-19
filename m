From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium initial_preferences is not read
Date: Sun, 19 Sep 2021 21:27:38 +0000
Message-ID: <138570.c922539490@nixpkgs.nixlore.dev>
In-Reply-To: <138570@nixpkgs.nixlore.dev>
References: <138570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138570#issuecomment-922539490
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It'd be great if we could avoid a custom patch but if there are not alternatives it would probably be acceptable.
I'm also surprised that "The standard location of the initial prefs is next to the chrome binary." If no other paths are searched it would seem like this isn't meant to be configurable. Another alternative would be to wrap `chromium.browser`.
