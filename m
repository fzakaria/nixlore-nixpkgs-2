From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trigger restartIfChanged when group membership changes
Date: Wed, 06 Jan 2021 20:41:26 +0000
Message-ID: <108580.c755661772@nixpkgs.nixlore.dev>
In-Reply-To: <108580@nixpkgs.nixlore.dev>
References: <108580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108580#issuecomment-755661772
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose you could add `users.users.extraGroups` to `systemd.services.nginx.restartTriggers`.

I'm not sure this is generic enough we should automatically do 🤔
