From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome extension "ddterm" does not work
Date: Sat, 04 Dec 2021 13:24:24 +0000
Message-ID: <125363.c986026960@nixpkgs.nixlore.dev>
In-Reply-To: <125363@nixpkgs.nixlore.dev>
References: <125363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125363#issuecomment-986026960
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought you need to have `wrapGAppsHook` in the build inputs so that the `wrapGApp` shell function is available?
