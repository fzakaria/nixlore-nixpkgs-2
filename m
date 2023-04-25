From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: Add tls option
Date: Tue, 25 Apr 2023 11:34:29 +0000
Message-ID: <227401.c1521637099@nixpkgs.nixlore.dev>
In-Reply-To: <227401@nixpkgs.nixlore.dev>
References: <227401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227401#issuecomment-1521637099
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Further more, I'd kinda like to see a integration with `security.acme` so that users will only need to pass the acmeDomains whose certificates need to be included and let the module handle permissions, service dependencies and so on. A full-fledged `security.acme` integration (aka. `enableAme` to auto request and use certificates instead of having the user manually specify them manually) would also be neat, but that is probably wishful thinking.

That would be neat. Could be an addition for an followup PR. Having this `file` loader might be a good starting point to further figure out how to integrate something like `enableACME`
