From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt6: init at 6.3.0
Date: Sun, 22 May 2022 11:56:13 +0000
Message-ID: <169296.c1133879619@nixpkgs.nixlore.dev>
In-Reply-To: <169296@nixpkgs.nixlore.dev>
References: <169296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169296#issuecomment-1133879619
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could the QtWebEngineProcess and resources issues be fixed here instead of in the downstream packages?

That would require digging into and patching around qtwebengine, not an easy fix and better having some help from the upstream. And currently upstream seems to have no interest to support having qt components installed in multiple prefixes.
