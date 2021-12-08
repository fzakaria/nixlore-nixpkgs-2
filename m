From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Draft: nixos/jellyfin: use upstream jellyfin unit
Date: Wed, 08 Dec 2021 22:01:15 +0000
Message-ID: <149715.r826994582@nixpkgs.nixlore.dev>
In-Reply-To: <149715@nixpkgs.nixlore.dev>
References: <149715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149715#pullrequestreview-826994582
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You will also want to override upstream's `EnvironmentFile=` option, which tries to read `/etc/default/jellyfin`, by setting `EnvironmentFile = ""` in `serviceConfig`.

With these changes, the test passes without issues :tada:
