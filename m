From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glib fails to build for aarch64-linux
Date: Mon, 28 Nov 2022 01:49:00 +0000
Message-ID: <203363.c1328421646@nixpkgs.nixlore.dev>
In-Reply-To: <203363@nixpkgs.nixlore.dev>
References: <203363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203363#issuecomment-1328421646
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `meson.build:2413:2: ERROR: Program 'xsltproc' not found or not executable`

Duplicate of #201994

- Fix for unstable: http://nixpk.gs/pr-tracker.html?pr=200760
- Fix for 22.11: http://nixpk.gs/pr-tracker.html?pr=202257
