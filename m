From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: enable automatic plugins registration
Date: Sat, 09 Sep 2023 15:06:12 +0000
Message-ID: <254250.c1712532734@nixpkgs.nixlore.dev>
In-Reply-To: <254250@nixpkgs.nixlore.dev>
References: <254250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254250#issuecomment-1712532734
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using home-manager, you can do something like
```
  extraConfig = ''
    register ${pkgs.nushellPlugins.query}/bin/nu_plugin_query
  '';
```
if that is unrelated to the problem you are describing, could you give an example of your problem ?
(the above is how I register the plugin I use).
