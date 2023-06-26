From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logrotate: don't try to get user/group names
Date: Mon, 26 Jun 2023 14:28:31 +0000
Message-ID: <237414.c1607610222@nixpkgs.nixlore.dev>
In-Reply-To: <237414@nixpkgs.nixlore.dev>
References: <237414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237414#issuecomment-1607610222
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@surfaceflinger for now you can do `services.logrotate.checkConfig = false;`
