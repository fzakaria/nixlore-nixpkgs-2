From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fontconfig broken in NixOS 21.11
Date: Tue, 07 Dec 2021 23:00:14 +0000
Message-ID: <149462.c988322810@nixpkgs.nixlore.dev>
In-Reply-To: <149462@nixpkgs.nixlore.dev>
References: <149462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149462#issuecomment-988322810
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting to `2.13.93` will cause even more problems (e.g. https://github.com/NixOS/nixpkgs/issues/129733), so if we really need to revert we should probably use `2.13.92` (although other stuff might get broken anyway 🤷). I no longer remember the details but I think [this](https://gitlab.freedesktop.org/fontconfig/fontconfig/-/issues/277) is the reason `2.13.93` broke a lot of things.
