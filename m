From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper: additional config options
Date: Sat, 27 Aug 2022 16:42:15 +0000
Message-ID: <188273.c1229224808@nixpkgs.nixlore.dev>
In-Reply-To: <188273@nixpkgs.nixlore.dev>
References: <188273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188273#issuecomment-1229224808
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wow there's a lot more to do on this module than I initially anticipated. I need to somehow befriend `settings` with `configFile` now — or at least make `settings` nullable. I guess having `fromTOML` makes it somewhat easier, but still

Or not — it's not even toml.
