From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support/makeDesktopItem: make overridable
Date: Sat, 18 Jun 2022 15:25:56 +0000
Message-ID: <177039.c1159483402@nixpkgs.nixlore.dev>
In-Reply-To: <177039@nixpkgs.nixlore.dev>
References: <177039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177039#issuecomment-1159483402
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't the `makeOverridable` call be after `callPackage`, like in #158968? I know there were some subtle semantic differences between both, but I sadly don't remember any details.
