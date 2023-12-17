From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tor-browser: use system install & simplify wrapper
Date: Sun, 17 Dec 2023 00:31:01 +0000
Message-ID: <260871.c1858998173@nixpkgs.nixlore.dev>
In-Reply-To: <260871@nixpkgs.nixlore.dev>
References: <260871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260871#issuecomment-1858998173
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So, is the `~/.local/share/tor-browser/TorBrowser/Data/Browser/` -> `~/.tor project/firefox/` change fine like this?
> Should we add a release notes entry?

I didn't test it indepth but it seemed to work for me. 😅 I don't know if we break tor logins (forget how they are called) or custom settings
