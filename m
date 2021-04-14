From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adopt a convention for a *persistent* mutable systemd unit directory.
Date: Wed, 14 Apr 2021 21:02:02 +0000
Message-ID: <119306.c819829651@nixpkgs.nixlore.dev>
In-Reply-To: <119306@nixpkgs.nixlore.dev>
References: <119306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119306#issuecomment-819829651
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deliciouslytyped I didn't like this change in the beginning either, but making `SYSTEMD_UNIT_PATH` configurable solved the problem for me.

I have also readded the Dysnomia module that now uses this new configuration property to provide a mutable persistent systemd folder.
