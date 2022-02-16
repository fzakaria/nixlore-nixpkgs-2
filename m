From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add dataFolder option to vaultwarden service
Date: Wed, 16 Feb 2022 18:48:38 +0000
Message-ID: <159973.c1042022203@nixpkgs.nixlore.dev>
In-Reply-To: <159973@nixpkgs.nixlore.dev>
References: <159973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159973#issuecomment-1042022203
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the error it seems like we should set `services.vaultwarden.config.dataFolder = "${cfg.dataFolder}/data";` in the module configuration.

@symphorien I understand what you're saying, but doesn't the provided `description` clarify the situation? I'm under the impression @sjau ran into issues because they didn't set ownership/permissions accordingly.
