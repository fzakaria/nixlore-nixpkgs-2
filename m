From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] morgen: Don't depend on an unsupported electron version
Date: Tue, 10 Jan 2023 08:47:28 +0000
Message-ID: <206215.c1376916998@nixpkgs.nixlore.dev>
In-Reply-To: <206215@nixpkgs.nixlore.dev>
References: <206215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206215#issuecomment-1376916998
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Apparently you aren't supposed to just reference `electron`: [#201768 (comment)](https://github.com/NixOS/nixpkgs/pull/201768#issuecomment-1320158496)

Thanks for the info. I'm not sure that I like that, but let's stick to the convention then. I've just pushed a change hardcoding that to electron 22 (the current latest). As far as I could test morgen works fine with it.
