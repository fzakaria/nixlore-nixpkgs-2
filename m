From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-runner: Fix execute() flakiness
Date: Sun, 24 Oct 2021 19:24:13 +0000
Message-ID: <142747.c950380299@nixpkgs.nixlore.dev>
In-Reply-To: <142747@nixpkgs.nixlore.dev>
References: <142747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142747#issuecomment-950380299
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I do care… I reimplemented everything to use base64. This way we get around this shifting window stuff by just matching `\n`.
