From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: turbovnc: vncviewer fails to start when JAVA_HOME is set in the environment
Date: Thu, 08 Jul 2021 00:24:17 +0000
Message-ID: <129582.c876021501@nixpkgs.nixlore.dev>
In-Reply-To: <129582@nixpkgs.nixlore.dev>
References: <129582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129582#issuecomment-876021501
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `JAVA_HOME` is not a path-like variable. Should be `--set` or `--set-default`.

Ah, that makes sense, I didn't know that.

PR to fix it: #129590
