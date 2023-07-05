From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avrdude: fix huge closure size by removing PostScript docs
Date: Wed, 05 Jul 2023 13:18:13 +0000
Message-ID: <241686.r1514502566@nixpkgs.nixlore.dev>
In-Reply-To: <241686@nixpkgs.nixlore.dev>
References: <241686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241686#pullrequestreview-1514502566
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The intent is good. Maybe we want to leave a one line comment, that the removal of the file happens to prevent this huge closure size increase. Also I dont think we need to "-f" . Without that flag we would notice, if the file ever happens to be removed upstream.

Reviewed-by: nagy <nagy@users.noreply.github.com>
