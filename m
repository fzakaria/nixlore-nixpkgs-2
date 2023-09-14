From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: fix type of `settings.url_preview_url_blacklist`
Date: Thu, 14 Sep 2023 20:07:48 +0000
Message-ID: <255136.c1720072194@nixpkgs.nixlore.dev>
In-Reply-To: <255136@nixpkgs.nixlore.dev>
References: <255136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255136#issuecomment-1720072194
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I'm fine with nudging our users (through eval errors), that how we handled their intent was wrong and that they have to get up and fix things, so their intent gets properly realized.

Fully agree with that! But wanted to have a second opinion though considering that this patch will break evaluations on purpose.

> a blacklist (sic!).

Is this a reference to https://github.com/matrix-org/synapse/blob/329597022ee02516e5cbee11fcd566e05609b724/synapse/config/repository.py#L240

;-)
