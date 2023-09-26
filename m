From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidal-hifi: build from source
Date: Tue, 26 Sep 2023 22:28:49 +0000
Message-ID: <252307.c1736389864@nixpkgs.nixlore.dev>
In-Reply-To: <252307@nixpkgs.nixlore.dev>
References: <252307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252307#issuecomment-1736389864
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this PR stale, btw? I would be interested in this being a thing, lol

It is a little bit stale. I need help with it from someone who is more experienced building Node packages. I realized that this application in particular is quite difficult to package because of the requirement for widevine support. It uses several git dependencies and IIRC one other from NPM that just doesn't want to build.
