From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: kill private dbus instance on exit
Date: Thu, 22 Apr 2021 17:56:38 +0000
Message-ID: <120222.c825064470@nixpkgs.nixlore.dev>
In-Reply-To: <120222@nixpkgs.nixlore.dev>
References: <120222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120222#issuecomment-825064470
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thinking about it, might be nice to simply exec libreoffice if we don't launch a private dbus too. no reason to keep the shell around if it's already clear that there's no cleanup to be done
