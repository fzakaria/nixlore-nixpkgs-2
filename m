From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud: restrict web server support to nginx; stop sharing nginx user/group; improve setup service
Date: Mon, 27 Jul 2020 05:50:55 +0000
Message-ID: <93584.c664134237@nixpkgs.nixlore.dev>
In-Reply-To: <93584@nixpkgs.nixlore.dev>
References: <93584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93584#issuecomment-664134237
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- removed option `nextcloud.nginx.enable`. Nginx is now the only supported web server.
- modified nextcloud-setup service to fix group ownership of nextcloud files if they don't match.
  All installations prior to this PR will be fixed by this. (changed from nginx -> nextcloud).
