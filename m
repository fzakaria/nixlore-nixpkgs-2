From: "FedX-sudo" <FedX-sudo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Zrythm: 1.0.0-alpha.28.1.3 -> 1.0.0.beta.2.2.2
Date: Thu, 02 Jun 2022 13:38:08 +0000
Message-ID: <175505.c1144877406@nixpkgs.nixlore.dev>
In-Reply-To: <175505@nixpkgs.nixlore.dev>
References: <175505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175505#issuecomment-1144877406
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR has what appears to be the latest version that will build against the required dependencies. Unfortunately, I have been seeing some bugs with Zrythm that leave me tentative to merge it. Namely, it appears that (under Plasma Wayland at least) dconf is not working for some reason, causing the initial wizard to loop, and never save the user settings.
