From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome extension "ddterm" does not work
Date: Fri, 03 Dec 2021 13:29:42 +0000
Message-ID: <125363.c985522403@nixpkgs.nixlore.dev>
In-Reply-To: <125363@nixpkgs.nixlore.dev>
References: <125363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125363#issuecomment-985522403
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`wrapGAppsHook` only applies to stuff in `/bin` and `/libexec` by default so `/share/gnome-shell/extensions/ddterm@amezin.github.com/com.github.amezin.ddterm` will not actually get wrapped.
