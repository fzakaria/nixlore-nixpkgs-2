From: "dbeckwith" <dbeckwith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sublime Text needs libcurl dependency
Date: Sun, 21 Nov 2021 14:28:53 +0000
Message-ID: <146635.c974827413@nixpkgs.nixlore.dev>
In-Reply-To: <146635@nixpkgs.nixlore.dev>
References: <146635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146635#issuecomment-974827413
X-GitHub-Login: dbeckwith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sublime does not _auto-update_, it just checks for updates and shows a notification. You can disable the update check notification with a [user preference](https://stackoverflow.com/a/35269421). However, this doesn't appear to stop it from attempting to load libcurl on startup. In order to do that it would probably require a feature request for Sublime to only load libcurl on demand when it actually goes to check for updates (if update checks aren't disabled).
