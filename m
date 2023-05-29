From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfy: dynamic user + defaults
Date: Mon, 29 May 2023 13:53:19 +0000
Message-ID: <234498.c1567166867@nixpkgs.nixlore.dev>
In-Reply-To: <234498@nixpkgs.nixlore.dev>
References: <234498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234498#issuecomment-1567166867
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada The upgrade is currently broken when switching to the new module.
The previous permissions for the auth database were set to `cfg.user`, which no longer exists, and the dynamic user cannot read the existing files.
You should chown the needed files or at least write something in the release notes
