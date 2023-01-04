From: "skvl" <skvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: add option to configure bulk upload
Date: Wed, 04 Jan 2023 13:48:16 +0000
Message-ID: <209001.c1370950944@nixpkgs.nixlore.dev>
In-Reply-To: <209001@nixpkgs.nixlore.dev>
References: <209001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209001#issuecomment-1370950944
X-GitHub-Login: skvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And does it work adding this option in extraOptions too? If yes we could skip this PR if its okay for you :)

No. This doesn't work: nothing has appeared in `/var/lib/nextcloud/config/override.config.php` . May be some other config file been modified. I'm not familiar with Nextcloud configs to check this.
