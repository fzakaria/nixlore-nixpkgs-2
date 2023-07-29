From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] syncthingtray: fix plasmoid
Date: Sat, 29 Jul 2023 21:55:42 +0000
Message-ID: <246098.c1656922322@nixpkgs.nixlore.dev>
In-Reply-To: <246098@nixpkgs.nixlore.dev>
References: <246098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246098#issuecomment-1656922322
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK actually works now. We have to force-build the entire chain of deps as dynamic, otherwise symbol visibility breaks.
