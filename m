From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] libgudev: support cross-compilation by disabling introspection and vala
Date: Wed, 16 Jun 2021 18:14:34 +0000
Message-ID: <126165.c862602633@nixpkgs.nixlore.dev>
In-Reply-To: <126165@nixpkgs.nixlore.dev>
References: <126165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126165#issuecomment-862602633
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if we should backport that all into the release even if that is resolved shortly. Since upstream is not that responsive, I don't have high hopes that it'll happen soon.

Even if they (gobject-introspection upstream) merge the PR, there's still some work to do to get it actually working (I think there was a draft PR for meson too?). At least, some integration will still be required. I don't think it will happen very soon.
