From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Short-timed periodic freezes in Firefox
Date: Sat, 09 Jan 2021 12:36:56 +0000
Message-ID: <106018.c757143062@nixpkgs.nixlore.dev>
In-Reply-To: <106018@nixpkgs.nixlore.dev>
References: <106018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106018#issuecomment-757143062
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try using `pkgs.firefox-wayland` on Wayland. This fixed a bunch of performance issues for me.
