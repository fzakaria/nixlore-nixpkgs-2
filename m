From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: Add settings option
Date: Mon, 27 Dec 2021 14:31:33 +0000
Message-ID: <152029.c1001596064@nixpkgs.nixlore.dev>
In-Reply-To: <152029@nixpkgs.nixlore.dev>
References: <152029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152029#issuecomment-1001596064
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My one suggestion is that I think it now makes sense to make the config location configurable

I think this PR strikes a nice balance because `adguardhome` still manages its own configuration. This PR grafts configuration on top of what `adguardhome` manages, it doesn't attempt to provide any user management of the configuration in a sense that conflicts with the app. Personally, I think this PR is perfect as it is...
