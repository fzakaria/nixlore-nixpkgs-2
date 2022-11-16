From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox, thunderbird, librewolf: Enable wayland support by default
Date: Wed, 16 Nov 2022 08:38:44 +0000
Message-ID: <201359.r1182121494@nixpkgs.nixlore.dev>
In-Reply-To: <201359@nixpkgs.nixlore.dev>
References: <201359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201359#pullrequestreview-1182121494
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the one hand, `firefox-wayland` is superior to the experience on xwayland and I've been using it because of that but OTOH Mozilla explicitly decided against enabling wayland by default and it's kind of their decision whether they deem their wayland support to be production-ready.

What Fedora did here was to enable wayland by default in `firefox` but offer a `firefox-x11`. I think we should do the same.
