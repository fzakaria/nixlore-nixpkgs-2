From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] skawarePackages: add man page documentation ports
Date: Tue, 27 Apr 2021 08:28:12 +0000
Message-ID: <113118.c827421090@nixpkgs.nixlore.dev>
In-Reply-To: <113118@nixpkgs.nixlore.dev>
References: <113118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113118#issuecomment-827421090
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They seem to be update quite frequently, I think it’s okay if we add them to the “official” skaware release outputs instead of putting them in different attributes. They might be slightly out of date, but better than no manpage by default.

Can we just pull them in one `skawarePackages.manpages` and then add them to the post-install of build-skaware package?
