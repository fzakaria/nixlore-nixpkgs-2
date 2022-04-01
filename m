From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mastodon-init-db.service fails to execute
Date: Fri, 01 Apr 2022 10:06:04 +0000
Message-ID: <124541.c1085708019@nixpkgs.nixlore.dev>
In-Reply-To: <124541@nixpkgs.nixlore.dev>
References: <124541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124541#issuecomment-1085708019
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @Obikawa, sorry for not reaching back for almost a year...
In the meantime a lot has changed in the NixOS Mastodon module. Are you still using it and if yes could you try to check wether the issue still persists?

Btw, you don't need to explicitly set options to their default values. It can even lead to unexpected results, as we might change the default values in the future.
