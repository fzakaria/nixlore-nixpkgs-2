From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: supercollider: Another instance of "Could not load the Qt platform plugin"
Date: Mon, 29 Mar 2021 15:57:39 +0000
Message-ID: <116548.c809498471@nixpkgs.nixlore.dev>
In-Reply-To: <116548@nixpkgs.nixlore.dev>
References: <116548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116548#issuecomment-809498471
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please refer to the Nixpkgs manual [section](https://nixos.org/manual/nixpkgs/stable/#sec-language-qt) about packaging Qt applications, particularly the section labeled "Locating runtime dependencies" regarding `wrapQtAppsHook`.
