From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: make `poolSettings` properly overridable
Date: Fri, 23 Jul 2021 23:06:52 +0000
Message-ID: <131248.c885954963@nixpkgs.nixlore.dev>
In-Reply-To: <131248@nixpkgs.nixlore.dev>
References: <131248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131248#issuecomment-885954963
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually you're right. The only setting where leaving it as-is is debatable is `pm = "dynamic";`, but a single setting ain't worth the effort, so I'm going to close this.
