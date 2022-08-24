From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] gomod2nix: init at 1.3.0
Date: Wed, 24 Aug 2022 07:32:45 +0000
Message-ID: <188035.c1225312406@nixpkgs.nixlore.dev>
In-Reply-To: <188035@nixpkgs.nixlore.dev>
References: <188035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188035#issuecomment-1225312406
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I hadn't tried that before, but it works fine since ...

Thanks.

>  I don't want to block this particular PR on an auto-updater feature.

I won't block this PR on this but I'd really prefer that it be done soon so we have it before too many people start trying to use this. I would consider it a blocker to promoting `buildGoApplication`.

I (may) have a few other nits but I think this is fine for now, probably easier if I do a follow up PR once I've experimented with this more.

Also would you be okay with moving the upstream repo to `nix-community`?
