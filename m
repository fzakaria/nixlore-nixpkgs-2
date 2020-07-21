From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud: restrict web server support to nginx; stop sharing nginx user/group; improve setup service
Date: Tue, 21 Jul 2020 21:46:44 +0000
Message-ID: <93584.c662123237@nixpkgs.nixlore.dev>
In-Reply-To: <93584@nixpkgs.nixlore.dev>
References: <93584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93584#issuecomment-662123237
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did anyone of you test what happens when deploying this configuration to an existing Nextcloud instance? Also, what's supposed to happen if `cfg.user` changes (or someone switches e.g. from `nginx` to `httpd`?).
