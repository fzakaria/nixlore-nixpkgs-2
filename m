From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: test freebox component
Date: Sat, 03 Apr 2021 17:19:29 +0000
Message-ID: <118415.c812896602@nixpkgs.nixlore.dev>
In-Reply-To: <118415@nixpkgs.nixlore.dev>
References: <118415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118415#issuecomment-812896602
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  home-assistant, home-assistant.passthru.tests on x86_64-darwin Queued — Waiting to run this check... 

Wonder if it would be sensible to set `meta.platform` to exclude darwin.
