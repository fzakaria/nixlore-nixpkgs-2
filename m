From: "icewind1991" <icewind1991@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud fails code integrity check
Date: Tue, 21 Feb 2023 16:17:05 +0000
Message-ID: <192400.c1438752210@nixpkgs.nixlore.dev>
In-Reply-To: <192400@nixpkgs.nixlore.dev>
References: <192400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192400#issuecomment-1438752210
X-GitHub-Login: icewind1991
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starting with nc26 you can disable the behavior that is currently patched out by setting `NC_setup_create_db_user=false` during the setup. So we should be able to have the check pass with nc26.

See https://github.com/nextcloud/server/pull/36428
