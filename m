From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: manual: Attrset examples do not render correctly, showing as JSON instead
Date: Tue, 27 Oct 2020 19:29:20 +0000
Message-ID: <101525.c717484238@nixpkgs.nixlore.dev>
In-Reply-To: <101525@nixpkgs.nixlore.dev>
References: <101525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101525#issuecomment-717484238
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aside: `literalExample` doesn't seem to work properly either when containing multiple lines, e.g. https://github.com/NixOS/nixpkgs/blob/13d0c311e3ae923a00f734b43fd1d35b47d8943a/nixos/modules/services/networking/znc/default.nix#L128-L130

renders as [(link)](https://search.nixos.org/options?show=services.znc.config&query=services.znc.config&from=0&size=30&sort=relevance&channel=20.09#disabled):

**Example value:** `"{\n LoadModule = [ \"webadmin\" \"adminlog...`

Edit: Looks like it works on the [option page](https://nixos.org/manual/nixos/stable/options.html#opt-services.znc.config) but not on the options search page.
