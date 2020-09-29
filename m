From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: J addons
Date: Tue, 29 Sep 2020 15:45:57 +0000
Message-ID: <97940.c700795109@nixpkgs.nixlore.dev>
In-Reply-To: <97940@nixpkgs.nixlore.dev>
References: <97940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97940#issuecomment-700795109
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we can do it with something like a "wrap plugins" approach.

The guys did something like that with MPV. It sets some passthru info and uses it in order to build MPV with plugins without triggering rebuilds.
