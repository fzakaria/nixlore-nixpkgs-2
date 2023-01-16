From: "whentze" <whentze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] prometheus-exporters: fix rspamd exporter
Date: Mon, 16 Jan 2023 17:11:14 +0000
Message-ID: <211113.c1384343145@nixpkgs.nixlore.dev>
In-Reply-To: <211113@nixpkgs.nixlore.dev>
References: <211113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211113#issuecomment-1384343145
X-GitHub-Login: whentze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Criteria for a backport are definitely met, as this fixes a 22.05->22.11 regression: In 22.11, the rspamd exporter module is currently plainly broken.
