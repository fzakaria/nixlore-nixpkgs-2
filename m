From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki-bin: init at 2.1.36
Date: Mon, 21 Dec 2020 17:37:11 +0000
Message-ID: <106638.c749102786@nixpkgs.nixlore.dev>
In-Reply-To: <106638@nixpkgs.nixlore.dev>
References: <106638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106638#issuecomment-749102786
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timo Kaufmann <notifications@github.com> writes:

>> If it works in XWayland and there's an easy way to force that via a wrapper, I could at least do that.
>
> Since this already tripped up two people, I think we should add the wrapper. Clearing the environment seemed to work, do you know which variables were at fault? If not, @kisik21 could you try to find out?

If you set `QT_QPA_PLATFORM=xcb`, Qt uses X11 to display windows. This
variable should be set in the wrapper.

---
Sincerely,
Vika
