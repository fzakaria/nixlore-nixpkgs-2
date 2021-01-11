From: "neonfuz" <neonfuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: clicking links does not open them in browser
Date: Mon, 11 Jan 2021 16:08:28 +0000
Message-ID: <108995.c758055227@nixpkgs.nixlore.dev>
In-Reply-To: <108995@nixpkgs.nixlore.dev>
References: <108995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108995#issuecomment-758055227
X-GitHub-Login: neonfuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just a guess, since I don't use KDE, but discord has `xdg-utils` provided to it by its wrapper as far as I'm aware, but KDE might have its own xdg-open binary with different logic to select the browser.

how does discord provide xdg-utils with it's wrapper? I don't see it in the code, the wrapper mostly provides libraries, it doesn't touch the path which is how xdg-utils would be found because it's a binary not a library.
