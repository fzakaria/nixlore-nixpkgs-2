From: "cmoog" <cmoog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker bypasses NixOS firewall exposing ports on the external interface
Date: Fri, 19 Aug 2022 20:19:59 +0000
Message-ID: <111852.c1221062656@nixpkgs.nixlore.dev>
In-Reply-To: <111852@nixpkgs.nixlore.dev>
References: <111852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111852#issuecomment-1221062656
X-GitHub-Login: cmoog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Woah. This is a massive footgun. Maybe we should also add a warning message in the terminal if `networking.firewall.enable && virtualisation.docker.enable`. Should be pretty easy with this: https://github.com/NixOS/nixpkgs/blob/69a35ff92dc404bf04083be2fad4f3643b2152c9/nixos/doc/manual/development/assertions.section.md#warnings-sec-assertions-warnings
