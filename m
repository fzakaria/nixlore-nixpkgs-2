From: "jbalme" <jbalme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Mon, 25 Jan 2021 21:12:38 +0000
Message-ID: <100655.c767116008@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-767116008
X-GitHub-Login: jbalme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[102178](https://github.com/NixOS/nixpkgs/pull/102178) should make my glibc monkeypatch redundant in a cleaner way (I only did it that way to avoid forcing a rebuild of the world which I don't want to deal with on my potato, and this avoids that too from what I can tell), though I'll give another stab at making a comfy bwrap
