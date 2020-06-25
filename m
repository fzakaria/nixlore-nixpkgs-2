From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add vend support to go-modules
Date: Thu, 25 Jun 2020 05:37:30 +0000
Message-ID: <89453.c649230547@nixpkgs.nixlore.dev>
In-Reply-To: <89453@nixpkgs.nixlore.dev>
References: <89453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89453#issuecomment-649230547
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused. The whole point of this PR is to add some tools and make package maintainers lives easier. Just because it doesn't fix literally every usage of overrideModAttrs doesn't mean we should reject it. It still dramatically simplifies a bunch of other packages and provides a nice base to delve into aerc and mautrix (which have some weird bug related to native dependencies at build time)...

Honestly given how much feedback was received on this, we probably should have merged this much earlier than 21 days after the first PR :)
