From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: update nginx config
Date: Sun, 16 Aug 2020 13:23:37 +0000
Message-ID: <95508.c674526277@nixpkgs.nixlore.dev>
In-Reply-To: <95508@nixpkgs.nixlore.dev>
References: <95508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95508#issuecomment-674526277
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand though why the CSS file lands in the datadirectory and not in the (writable) `/store-apps`-prefix where the app itself is installed as well.

This seems to be an internal Nextcloud problem though (that doesn't mean that it isn't NixOS-related) which would also explain why you don't have any errors in your browser console. One symptom I see btw is that the maps are just white without any additional info, maybe that's caused by this error.

Unfortunately I don't know the app-installer well enough. Do you want to take a look? Otherwise I can investigate further at some point in the next week(s).
