From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaged Kate doesn't include Nix syntax highlighting
Date: Wed, 23 Feb 2022 22:32:13 +0000
Message-ID: <161537.c1049280065@nixpkgs.nixlore.dev>
In-Reply-To: <161537@nixpkgs.nixlore.dev>
References: <161537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161537#issuecomment-1049280065
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix syntax highlight support was added to kdeframeworks in 5.88 (https://kde.org/announcements/frameworks/5/5.88.0/) however, nixos-21.11 uses frameworks 5.87. According to the help center in kate, you can add custom highlighting by placing the file in`$HOME/.local/share/org.kde.syntax-highlighting/syntax/` [(online source)](https://docs.kde.org/stable5/en/kate/katepart/highlight.html#katehighlight-xml-format)
