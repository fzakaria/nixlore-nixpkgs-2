From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-touch-detector: add icon
Date: Fri, 19 May 2023 21:21:23 +0000
Message-ID: <232889.c1555266154@nixpkgs.nixlore.dev>
In-Reply-To: <232889@nixpkgs.nixlore.dev>
References: <232889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232889#issuecomment-1555266154
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would just use a basic `fetchurl` and put it inside the main expression (so not in a different file).
