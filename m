From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] supercollider: add plugin support; supercolliderPlugins.sc3-plugins: init at 3.11.1
Date: Mon, 18 Apr 2022 10:18:56 +0000
Message-ID: <147011.c1101291203@nixpkgs.nixlore.dev>
In-Reply-To: <147011@nixpkgs.nixlore.dev>
References: <147011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147011#issuecomment-1101291203
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've remodeled the plugin wrapper implementation after more popular packages (e.g. gimp, ibus) and made it a seperate `supercollider-with-plugins` wrapper rather than making it automatically wrap the derivation when `plugins` is passed as an argument to the package

Assuming test still passes in OfBorg and @JeffreyBenjaminBrown doesn't notice issues in the testing they mentioned on Discourse, do you have other comments or think this will be good to merge now @SuperSandro2000 since the plugin wrapping is now implemented more in line with other packages?

Thank you for your help with this PR!
