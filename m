From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg/mime: add config for associations between mimetypes and applications
Date: Thu, 22 Apr 2021 22:08:33 +0000
Message-ID: <120087.r642724034@nixpkgs.nixlore.dev>
In-Reply-To: <120087@nixpkgs.nixlore.dev>
References: <120087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120087#pullrequestreview-642724034
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

See https://github.com/nix-community/home-manager/blob/7e5fee4268f53be8758598b7634dff8b3ad8a22b/modules/misc/xdg-mime-apps.nix for the home-manager equivalent module.

One key difference I see is that they use `type = types.attrsOf strListOrSingleton;` instead of a simple string attrset. Please do this as well.

All other differences that I could find are bike shedding/consistency related. (How much do we want to keep the same or a similar interface to home manager?)
