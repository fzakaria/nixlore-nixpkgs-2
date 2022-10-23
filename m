From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Sun, 23 Oct 2022 11:27:14 +0000
Message-ID: <191768.c1288090637@nixpkgs.nixlore.dev>
In-Reply-To: <191768@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#issuecomment-1288090637
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: also checked the remaining open checkboxes for stuff that seems solved.

I crossed out the `services.grafana.path` thing though as it's not part of rfc42 and shouldn't be handled here, the change is big enough already. IMHO if you want to continue using your .ini you should write a small service with `systemd.services.grafana = {}` rather than using this module because this module would provide almost no additional value in that case.
