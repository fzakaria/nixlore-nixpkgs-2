From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.homeassistant: build homeassistant package (proposal)
Date: Mon, 27 Dec 2021 17:24:34 +0000
Message-ID: <152331.c1001667136@nixpkgs.nixlore.dev>
In-Reply-To: <152331@nixpkgs.nixlore.dev>
References: <152331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152331#issuecomment-1001667136
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you are misunderstanding how custom components are integrated.

Home Assistant allows you to drop custom components into a `custom_components` directory below your config directory, it will import these automatically.

Sadly we are currently lacking options for integrating custom components or lovelace modules easily from the module surface.
