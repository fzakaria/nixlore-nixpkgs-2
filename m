From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 28.17.0 -> 29.0.0, switch to gtk3
Date: Thu, 04 Feb 2021 14:27:17 +0000
Message-ID: <111920.c773350657@nixpkgs.nixlore.dev>
In-Reply-To: <111920@nixpkgs.nixlore.dev>
References: <111920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111920#issuecomment-773350657
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, GTK3 is optional and is already present on Stable. We are just defaulting it to true; if anyone wants the old behaviour, it is just a matter of changing an option.

The only reason I can think it would be annoying is if some configuration was drastically changed from GTK2 to GTK3 - such as "file locations, fine-tuning options" etc.

Just backport everything.
