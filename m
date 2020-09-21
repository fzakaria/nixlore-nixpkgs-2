From: "storvik" <storvik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should dart and cache be made available when installing Flutter?
Date: Mon, 21 Sep 2020 19:36:24 +0000
Message-ID: <98405.c696327809@nixpkgs.nixlore.dev>
In-Reply-To: <98405@nixpkgs.nixlore.dev>
References: <98405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98405#issuecomment-696327809
X-GitHub-Login: storvik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh, thanks! I was wondering if I could solve it by installing dart separately, but wasn't sure it was recommended as dart version may differ from dart used by Flutter. I also have some issues when using `flutter-dev` as lsp-dart looks for `flutter`. Any workarounds here? Maybe it's better if lsp-dart adds a `defcustom` for customizing flutter executable name?

I see that you are the maintainer of lsp-dart. Great work, much appreciated!
