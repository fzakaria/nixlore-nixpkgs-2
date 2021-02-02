From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hidepid: remove module, it's broken
Date: Tue, 02 Feb 2021 08:56:46 +0000
Message-ID: <111635.c771477359@nixpkgs.nixlore.dev>
In-Reply-To: <111635@nixpkgs.nixlore.dev>
References: <111635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111635#issuecomment-771477359
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How would I go about adding a trace to the module / is there some official infrastructure for doing this?
Or should I just add `builtins.trace` in config after `mkIf config.security.hideProcessInformation` (hopefully this is lazy enough then)?
