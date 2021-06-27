From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init vikunja package and module
Date: Sun, 27 Jun 2021 12:51:00 +0000
Message-ID: <126531.c869156650@nixpkgs.nixlore.dev>
In-Reply-To: <126531@nixpkgs.nixlore.dev>
References: <126531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126531#issuecomment-869156650
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Set `services.vikunja.settings.files.basepath` setting to `${cfg.stateDir}/files` by default to fix file management (probably broken due to DynamicUser / user without home directory)
* Append slash to `services.vikunja.settings.service.frontendurl setting` to fix for example OIDC redirects
