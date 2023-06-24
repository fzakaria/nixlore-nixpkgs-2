From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud: can't upgrade to NC27 with extraApps
Date: Sat, 24 Jun 2023 09:36:57 +0000
Message-ID: <239011.c1605338978@nixpkgs.nixlore.dev>
In-Reply-To: <239011@nixpkgs.nixlore.dev>
References: <239011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239011#issuecomment-1605338978
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sup3Legacy as long as there's no release from `news` that supports Nextcloud 27 we cannot do much to fix that unfortunately, i.e. for now you'll either need to stick with v26 or uninstall this app temporarily.

However, this weird error message is in fact a bug (the lock entry for this app for v27 was malformed in nixpkgs because the app was attempted to be added even though there's no support) and I opened #239542 to make sure that you'll get a slightly better error-message.
