From: "arkivm" <arkivm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Notion Repackaged
Date: Tue, 12 Oct 2021 21:23:53 +0000
Message-ID: <141238.c941586665@nixpkgs.nixlore.dev>
In-Reply-To: <141238@nixpkgs.nixlore.dev>
References: <141238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141238#issuecomment-941586665
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mys31f I was working on packaging the official notion app. It is still [WiP](https://github.com/arkivm/nixpkgs/tree/darwin-notion-app). It refuses to open in on aarch64-darwin stating that the app is not installed properly (It has to be moved to `Applications` folder and pointing to this [page](https://www.notion.so/How-to-fix-Notion-Mac-app-installation-b2be23041a0b4b948aa675184abc9165)). I tried doing it manually, no luck. I haven't gotten around to fixing it. I can give a try integrating `notion-repackaged` sometime in the next few weeks. Hopefully, I will fix the official app as well. Meanwhile, you can give the WiP a try.
