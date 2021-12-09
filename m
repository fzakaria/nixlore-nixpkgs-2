From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Thu, 09 Dec 2021 02:32:57 +0000
Message-ID: <104457.c989448883@nixpkgs.nixlore.dev>
In-Reply-To: <104457@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#issuecomment-989448883
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [X] ~Add fix for `t/nodatacow.t`.~ Not needed when `Inline::C` is enabled.
- [X] Disable `t/lei-sigpipe.t`. Reported upstream.
- [X] Disable `t/lei_to_mail.t`. Reported upstream.
- [X] Enable `Inline::C` in tests.
- [X] Add `libgit2` in `buildInputs`.
