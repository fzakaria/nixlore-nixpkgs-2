From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide: remove issue #56943 workarounds
Date: Fri, 30 Dec 2022 16:42:16 +0000
Message-ID: <208268.c1368005265@nixpkgs.nixlore.dev>
In-Reply-To: <208268@nixpkgs.nixlore.dev>
References: <208268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208268#issuecomment-1368005265
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that some of the other setup hooks (¿was it gdk-pixbuf, or the maybe the removed `hicolor-icon-theme`?) may suffer from the same problem, even though the comment, if present, only tends to mention g-i.

Running the programs might not be a best check, since many of the necessary variables will likely already be present in the environment (propagated from e.g. terminal emulator or window manager). But if you checked the wrappers with diffoscope and there were no differences then it should be probably.
