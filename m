From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Drop spidermonkey from aliases
Date: Thu, 08 Oct 2020 15:50:10 +0000
Message-ID: <100026.c705660430@nixpkgs.nixlore.dev>
In-Reply-To: <100026@nixpkgs.nixlore.dev>
References: <100026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100026#issuecomment-705660430
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The idea was to have it as a "people that need a nix-shell with spidermonkey" thing for example, yet not have it get used for packages that get built, since spidermonkey isn't ABI upwards-compatible thus breaking stuff on every update

Putting it in aliases.nix means packages can't use it, which makes it obvious it's not meant to

Having it in all-packages was a bug from a rebase
