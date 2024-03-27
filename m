From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd 254: systemd-vconsole-setup fails in stage 1
Date: Wed, 27 Mar 2024 09:55:42 +0000
Message-ID: <257904.c2022351959@nixpkgs.nixlore.dev>
In-Reply-To: <257904@nixpkgs.nixlore.dev>
References: <257904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257904#issuecomment-2022351959
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The solution that would bring back the old behavior would be removing the `lib.mkIf (!cfg.earlySetup)` from the last line in this quoted snippet: [#257904 (comment)](https://github.com/NixOS/nixpkgs/issues/257904#issuecomment-1986440683)

Created a PR with the suggested fix. Let me know if there is more to do.
