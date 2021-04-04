From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libzip: install man-pages and add optionas for three optional dependencies
Date: Sun, 04 Apr 2021 20:57:17 +0000
Message-ID: <118464.c813098084@nixpkgs.nixlore.dev>
In-Reply-To: <118464@nixpkgs.nixlore.dev>
References: <118464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118464#issuecomment-813098084
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we want to enable them by default?

According to ofborg, around 100 to 500 packages depend on `libzip`. This means we would increase the closure size for all these packages while non of them use these features. I think the best way for packages what need these features would be a local `.override`, but I am not against it. I just tend towards no.
