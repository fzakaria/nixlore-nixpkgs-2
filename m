From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] beets: major refactoring
Date: Sun, 29 May 2022 23:41:45 +0000
Message-ID: <172032.c1140547929@nixpkgs.nixlore.dev>
In-Reply-To: <172032@nixpkgs.nixlore.dev>
References: <172032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172032#issuecomment-1140547929
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry folks, I'm currently driving across the country because I'm moving and don't have time to look into it.

My intuition: add a `builtin` field to the plug-in, then only use the `builtin = true` in the `installCheckPhase`.

If I have some downtime tonight I'll make the patch.
