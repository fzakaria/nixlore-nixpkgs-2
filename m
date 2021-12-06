From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Midnight Commander Editor syntax highlighting appears to be broken
Date: Mon, 06 Dec 2021 19:06:55 +0000
Message-ID: <149099.c987084980@nixpkgs.nixlore.dev>
In-Reply-To: <149099@nixpkgs.nixlore.dev>
References: <149099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149099#issuecomment-987084980
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Syntax highlighting works for me on `mc-4.8.27`. When in editor if you click `F9->Options->Syntax file` does it show you the syntax file with rules and includes? That's where the list is supposed to come from.

It should be a `~/.config/mc/mcedit/Syntax`. Make sure it's not empty by accident. It should be safe to move it away it if you want to check a default behaviour.
