From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Meson: init at 0.60.2
Date: Sun, 12 Dec 2021 23:56:22 +0000
Message-ID: <150486.r829687574@nixpkgs.nixlore.dev>
In-Reply-To: <150486@nixpkgs.nixlore.dev>
References: <150486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150486#pullrequestreview-829687574
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really a fan of such megaforks, they tend to be a maintenance nightmare. It would be much cleaner to just `overrideAttrs` since the majority of the expression remains the same.
