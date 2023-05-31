From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfy.sh: use dynamic user + add defaults
Date: Wed, 31 May 2023 12:52:56 +0000
Message-ID: <234811.c1570178486@nixpkgs.nixlore.dev>
In-Reply-To: <234811@nixpkgs.nixlore.dev>
References: <234811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234811#issuecomment-1570178486
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The warning about DynamicUser being off is fine to ignore IMO, as it's just a warning.
> 
> The base-url thing is real. You do have to set it when starting an instance, but I don't think having a default there makes any sense. I'm going to remove the default for attachment cache dir then. (let me know of course if you disagree).

It is also possible to just update the test
