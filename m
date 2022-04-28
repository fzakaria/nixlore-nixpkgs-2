From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client: segfault on initial startup
Date: Thu, 28 Apr 2022 07:27:59 +0000
Message-ID: <121594.c1111843897@nixpkgs.nixlore.dev>
In-Reply-To: <121594@nixpkgs.nixlore.dev>
References: <121594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121594#issuecomment-1111843897
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> can be worked around by deleting `~/.cache/Nextcloud` and `~/.local/share/Nextcloud`

(788119f suggests deleting `~/.cache/Nextcloud/qmlcache` might be sufficient, let's try that then)
