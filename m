From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling 'xmr-stak' service results in build error
Date: Fri, 22 Sep 2023 16:37:19 +0000
Message-ID: <256703.c1731719948@nixpkgs.nixlore.dev>
In-Reply-To: <256703@nixpkgs.nixlore.dev>
References: <256703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256703#issuecomment-1731719948
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> services.xmr-stak.cudaSupport.enable = false;

Ah, sorry. It does not work as it tries to hass non-existent `cudaSupport = false`. I'll send a PR to rip out the option entirely.
