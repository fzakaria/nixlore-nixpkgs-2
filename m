From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plausible: 1.3.0 -> 1.4.0
Date: Thu, 28 Oct 2021 10:38:53 +0000
Message-ID: <143345.c953723342@nixpkgs.nixlore.dev>
In-Reply-To: <143345@nixpkgs.nixlore.dev>
References: <143345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143345#issuecomment-953723342
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made 2 changes to the module.
- run postgres init script by the postgres user so as not to require sudo
- use loadcredentials for secrets.
- grouped the start commands into one script (the loadCredentials are not available in ExecPreStart).
