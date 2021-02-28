From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client: segfault on startup
Date: Sun, 28 Feb 2021 23:08:26 +0000
Message-ID: <114468.c787541919@nixpkgs.nixlore.dev>
In-Reply-To: <114468@nixpkgs.nixlore.dev>
References: <114468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114468#issuecomment-787541919
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ENFORCE: "allow_failure" in file

Just to confirm, you are using Nextcloud to sync to a Nextcloud server?

From a quick search, seems that this bug is caused by mixing OwnCloud and NextCloud clients/servers:

- https://github.com/nextcloud/desktop/issues/2536
- https://github.com/nextcloud/desktop/issues/1976
