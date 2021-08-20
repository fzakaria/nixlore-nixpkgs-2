From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bash: upgrade default version to 5
Date: Fri, 20 Aug 2021 09:58:52 +0000
Message-ID: <133495.c902580425@nixpkgs.nixlore.dev>
In-Reply-To: <133495@nixpkgs.nixlore.dev>
References: <133495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133495#issuecomment-902580425
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failing check is `.github/workflows/nixos-manual.yml`. It’s checking that the XML file has been updated from the Markdown file, which it hasn’t. You need to run `nixos/doc/manual/md-to-db.sh`.
