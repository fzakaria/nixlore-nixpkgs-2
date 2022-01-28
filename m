From: "nuxeh" <nuxeh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] url-bot-rs: init at 0.3.1; nixos/url-bot-rs: init
Date: Fri, 28 Jan 2022 11:48:59 +0000
Message-ID: <105315.c1024140607@nixpkgs.nixlore.dev>
In-Reply-To: <105315@nixpkgs.nixlore.dev>
References: <105315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105315#issuecomment-1024140607
X-GitHub-Login: nuxeh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt I made https://github.com/mweinelt/nixpkgs/pull/9, which is the simplest method i could come up with to allow both the existing module behaviour, and multiple network configurations which are available in url-bot-rs since v0.4.0, and by now have been reasonably well tested.

Would be interested to hear what you think. I hope it doesn't obfuscate things too much - i'm thinking mainly that the example I've added for the settings option is a multiple network configuration, which could be confusing, if it were possible to have multiple examples, i'd put a single network there too
