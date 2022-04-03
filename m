From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{jitsi-meet,prosody}: Reload prosody after switch
Date: Sun, 03 Apr 2022 16:52:51 +0000
Message-ID: <167013.c1086906642@nixpkgs.nixlore.dev>
In-Reply-To: <167013@nixpkgs.nixlore.dev>
References: <167013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167013#issuecomment-1086906642
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, the PR (#161587) was not merged yet :/

It works the same as `restartTriggers`, but it reloads instead. So what you put in would be all config files (`config.environment.??.source`), nothing more.
The service would then get reloaded if the config files changed, and restarted when anything else changed.
