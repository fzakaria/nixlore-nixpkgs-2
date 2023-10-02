From: "zk395" <zk395@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: imhex: File opening does not work
Date: Mon, 02 Oct 2023 22:12:57 +0000
Message-ID: <246512.c1743843359@nixpkgs.nixlore.dev>
In-Reply-To: <246512@nixpkgs.nixlore.dev>
References: <246512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246512#issuecomment-1743843359
X-GitHub-Login: zk395
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're on a wlroots-based window manager, you are probably going to have to additionally install the GTK portal backend. The wlroots one does not seem to have support for the file chooser. Additional discussion: https://github.com/WerWolv/ImHex/issues/723
