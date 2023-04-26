From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fluffychat: 1.10.0 -> 1.11.0, build from source
Date: Wed, 26 Apr 2023 15:13:28 +0000
Message-ID: <228282.r1402226358@nixpkgs.nixlore.dev>
In-Reply-To: <228282@nixpkgs.nixlore.dev>
References: <228282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228282#pullrequestreview-1402226358
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, you convinced me, let's remove fluffychat-bin and hope for the best.

I still think we should store the overrides in build-support but not willing to die on this hill (although flafy shares my opinion).

It will be made irrelevant anyway once https://github.com/NixOS/rfcs/pull/140 is merged
