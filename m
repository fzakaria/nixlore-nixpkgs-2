From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/go-neb: init
Date: Wed, 03 Jun 2020 19:35:21 +0000
Message-ID: <89327.c638416773@nixpkgs.nixlore.dev>
In-Reply-To: <89327@nixpkgs.nixlore.dev>
References: <89327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89327#issuecomment-638416773
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. It surprised me that they were exclusive modes, I was hoping it would operate in a hybrid mode, as e.g. [reliable RSS feed consumption requires state](https://github.com/matrix-org/go-neb/blob/81842c69f831b7dccaa685ccacbbe218d059d76c/services/rssbot/rssbot.go#L97-L98).

Supporting only the declarative mode in this module is reasonable though. Thanks for writing it! :)
