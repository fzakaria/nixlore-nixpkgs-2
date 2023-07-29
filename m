From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud occ can't find previewgenerator commands
Date: Sat, 29 Jul 2023 16:38:45 +0000
Message-ID: <245691.c1656785981@nixpkgs.nixlore.dev>
In-Reply-To: <245691@nixpkgs.nixlore.dev>
References: <245691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245691#issuecomment-1656785981
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't found anything obvious wrong[1], so let's try to find out what's wrong exactly.
Does the app appear when listing all installed apps (can be done with `nextcloud-occ app:list`)? Because considering that none of the commands from the app in question appear in the error-text (even though their names are fairly similar) is a strong indicator that this isn't the case.

[1] well, your comment regarding disabling `news` is incorrect, `news` is not compatible with nc27 currently, that's why it cannot be used ;-)
