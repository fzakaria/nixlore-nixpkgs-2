From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some more `qt.qpa.plugin: Could not load the Qt platform plugin "xcb" in "" even though it was found.` errors
Date: Tue, 13 Oct 2020 17:29:18 +0000
Message-ID: <100427.c707896695@nixpkgs.nixlore.dev>
In-Reply-To: <100427@nixpkgs.nixlore.dev>
References: <100427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100427#issuecomment-707896695
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed on master with c5a41da563485db7e34475321e22d45941de23d0 and on release-20.09 with 5f9c8a1976b63fb31d280f9d9fef3c0e678d0bec.

I did notice the theme was not OK for me on master, so we may need to downgrade to Qt 5.12 there as well. Let me know if there are any more issues!
