From: "flyx" <flyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Seafile WebDAV extension (dependencies, package, and integration to seafile service)
Date: Tue, 04 Mar 2025 12:27:10 +0000
Message-ID: <171878.c2697400390@nixpkgs.nixlore.dev>
In-Reply-To: <171878@nixpkgs.nixlore.dev>
References: <171878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171878#issuecomment-2697400390
X-GitHub-Login: flyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So... What's keeping this from being merged?

I lost interest in pushing this to get merged due to the long process. I just integrated it as local overlay on my system.

For the PR to be merged the seafobj/seafdav version should be updated (server and seahub have been bumped to `11.0.12` on nixos stable & unstable). Not sure whether this requires additional changes. In any case, I won't be doing it since the newer Seafile versions dropped support for postgres, which make me rather want to switch to an alternative than to upgrade.

Feel free to adopt the PR.
