From: "Kazimazi" <Kazimazi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium and Discord doesn't use xdg-open correctly when using sway
Date: Tue, 01 Sep 2020 20:54:16 +0000
Message-ID: <96897.c685126700@nixpkgs.nixlore.dev>
In-Reply-To: <96897@nixpkgs.nixlore.dev>
References: <96897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96897#issuecomment-685126700
X-GitHub-Login: Kazimazi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another possible option is that something like `$XDG_CONFIG_HOME` isn't set correctly within the sway context, so it doesn't find the correct settings

Setting `$XDG_CONFIG_HOME` didn't help.
