From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-exporter-nextcloud: require either tokenFile or passwordFile
Date: Thu, 14 Sep 2023 11:31:13 +0000
Message-ID: <254563.c1719276261@nixpkgs.nixlore.dev>
In-Reply-To: <254563@nixpkgs.nixlore.dev>
References: <254563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254563#issuecomment-1719276261
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many exporters already use assertions, it's just that the assertions are located in exporters.nix, not the exporters themselves.
