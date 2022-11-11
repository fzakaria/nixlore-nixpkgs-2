From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] obs-studio: 28.0.3 -> 28.1.2, plugins fixes
Date: Fri, 11 Nov 2022 14:20:03 +0000
Message-ID: <200639.c1311753493@nixpkgs.nixlore.dev>
In-Reply-To: <200639@nixpkgs.nixlore.dev>
References: <200639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200639#issuecomment-1311753493
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See discussion #194578 here, I don't need both but some need 27 until their plugins are compatible with 28 as far as I understood?

The plugins we have packaged and are not marked as broken are working. And that's the only thing we should care about. If we keep 27 we need to have two versions of most plugins which is insanity. People still using v27 should just use 22.05. :smirk: If I read correctly no one stepped up in the other PR that they've packaged obs-plugins themselves.
