From: "4JX" <4JX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensons: no desktop icons
Date: Thu, 25 May 2023 01:13:46 +0000
Message-ID: <154944.c1562125501@nixpkgs.nixlore.dev>
In-Reply-To: <154944@nixpkgs.nixlore.dev>
References: <154944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154944#issuecomment-1562125501
X-GitHub-Login: 4JX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made a PR for `gtk4-desktop-icons-ng-ding`, a similar technique can be used on the other desktop icon extensions. Would like if someone could test that everything's working.

Note the schema path bit, that was causing `JS ERROR: TypeError: Prefs.nautilusSettings is null`. For any path you cannot directly list with `gsettings list-recursively` you most likely need to do the `new_from_directory` thing (or otherwise find a way to make it find the schema source).
