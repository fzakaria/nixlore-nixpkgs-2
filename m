From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud recommends PostgreSQL
Date: Tue, 10 Jan 2023 17:23:12 +0000
Message-ID: <210063.c1377601528@nixpkgs.nixlore.dev>
In-Reply-To: <210063@nixpkgs.nixlore.dev>
References: <210063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210063#issuecomment-1377601528
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. In fact I won't recommend MySQL because we had to implement super-nasty workarounds because our mariadb was too new for Nextcloud and upstream didn't manage to fix the issues on their side (not sure if it's fixed today).

Using postgresql with Nextcloud has proven to work extremely well on multiple production instances, so strong :-1: to change that.

Hence, won't fix.
