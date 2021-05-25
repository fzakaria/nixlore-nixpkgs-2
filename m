From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow Firefox telemetry
Date: Tue, 25 May 2021 19:12:20 +0000
Message-ID: <121826.c848191296@nixpkgs.nixlore.dev>
In-Reply-To: <121826@nixpkgs.nixlore.dev>
References: <121826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121826#issuecomment-848191296
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure there is at least some people that want to package extensions in nixpkgs, which may or may not require allowing to load unsigned extensions / addons. Maybe it would be good to sign them then using AMO, but I don't think the workflow of installing unsigned extensions should be broken without giving a (good) alternative.

https://github.com/NixOS/nixpkgs/pull/91724/files

Note that I found this with a quick search, haven't really looked into this deeply -- maybe there actually isn't any requirement to load unsigned extension, but please consider this carefully and don't break other nix users's expectations without discussing.
