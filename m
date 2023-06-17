From: "katrinafyi" <katrinafyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add rutorrent service
Date: Sat, 17 Jun 2023 03:09:36 +0000
Message-ID: <216713.c1595594046@nixpkgs.nixlore.dev>
In-Reply-To: <216713@nixpkgs.nixlore.dev>
References: <216713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216713#issuecomment-1595594046
X-GitHub-Login: katrinafyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The throttle plugin is broken (throttle: Plugin failed to start.) since the config.php template is missing $throttleMaxSpeed. In https://github.com/Novik/ruTorrent/commit/06222a00375bdd0f1f1b5b58bda29e7025316428, this option was moved from within the plugin to the global configuration.
