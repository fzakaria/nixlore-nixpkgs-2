From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.postgresql: fix build
Date: Wed, 07 Jun 2023 16:30:08 +0000
Message-ID: <228349.r1468132570@nixpkgs.nixlore.dev>
In-Reply-To: <228349@nixpkgs.nixlore.dev>
References: <228349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228349#pullrequestreview-1468132570
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

After re-reading the message of https://git.alpinelinux.org/aports/plain/main/postgresql14/dont-use-locale-a-on-musl.patch?id=56999e6d0265ceff5c5239f85fdd33e146f06cb7, LGTM.

(tl;dr and for reference, if `locale` doesn't exist, it's fine, but on a musl system, `locale` from `musl-locales` may be called which breaks things, hence the absolute path which doesn't exist on musl)

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
