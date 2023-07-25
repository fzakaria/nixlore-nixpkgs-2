From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blackbox-terminal: confirmation dialog for closing a tab or window when there are running commands doesn't work
Date: Tue, 25 Jul 2023 08:09:21 +0000
Message-ID: <245310.c1649335736@nixpkgs.nixlore.dev>
In-Reply-To: <245310@nixpkgs.nixlore.dev>
References: <245310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245310#issuecomment-1649335736
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, the arrow function defined in https://gitlab.gnome.org/raggesilver/blackbox/-/blob/v0.14.0/src/widgets/Terminal.vala#L467-475 is never called. I don't know why but changing it back to a named function solves this problem. I'll open a MR to the upstream shortly.
