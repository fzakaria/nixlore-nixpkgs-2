From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: update nginx config
Date: Sat, 15 Aug 2020 16:08:42 +0000
Message-ID: <95508.c674417500@nixpkgs.nixlore.dev>
In-Reply-To: <95508@nixpkgs.nixlore.dev>
References: <95508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95508#issuecomment-674417500
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt AFAIK the merge-conflict should only be caused by indentation changes that were needed after the removal of `cfg.nginx.enable`. It *should* be possible to just copy the nginx-block from my branch to your module.
