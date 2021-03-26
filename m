From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PAM authentication for nginx not working on NixOS
Date: Fri, 26 Mar 2021 10:39:03 +0000
Message-ID: <117578.c808109674@nixpkgs.nixlore.dev>
In-Reply-To: <117578@nixpkgs.nixlore.dev>
References: <117578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117578#issuecomment-808109674
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, it's probably just about `NoNewPrivileges` basically. Those other settings just override it to `true` even if not set (or set to `false`): https://www.freedesktop.org/software/systemd/man/systemd.exec.html#NoNewPrivileges=

Is it possible to do PAM authentication without new privileges? :thinking:
