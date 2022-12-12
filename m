From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser: Process xxx (QtWebEngineProc) of user xxx dumped core.
Date: Mon, 12 Dec 2022 20:27:45 +0000
Message-ID: <204541.c1347258382@nixpkgs.nixlore.dev>
In-Reply-To: <204541@nixpkgs.nixlore.dev>
References: <204541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204541#issuecomment-1347258382
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue could be related to https://gitlab.freedesktop.org/pipewire/pipewire/-/issues/2633
That issue was addressed by commit https://gitlab.freedesktop.org/pipewire/pipewire/-/commit/2f397035b8ee26f7ba52a4829bb00b20dd39c852
which is in pipewire-0.3.62. I have pipewire-0.3.60, which is the latest in Nixpkgs
