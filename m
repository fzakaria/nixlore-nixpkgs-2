From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode, vscodium: fix/add insiders build
Date: Tue, 25 Oct 2022 00:18:20 +0000
Message-ID: <197584.c1289807415@nixpkgs.nixlore.dev>
In-Reply-To: <197584@nixpkgs.nixlore.dev>
References: <197584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197584#issuecomment-1289807415
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apparently it was broken for a long time.

Hi! Actually there is some previous discussion in https://github.com/NixOS/nixpkgs/issues/92565 and I think it should still applies here (i.e. `https://update.code.visualstudio.com/${version}/${plat}/insider` is likely not a stable url for insider builds and gets update 1-4 times a day so we didn't expose it to all-packages previously and expect folks to override the source in their overlays and auto-bump it with some CI).

Edit: I guess hash mismatch is already happening :-)
