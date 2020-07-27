From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riot-{web,desktop}: throw an error to use element-web
Date: Mon, 27 Jul 2020 19:25:33 +0000
Message-ID: <93774.c664591504@nixpkgs.nixlore.dev>
In-Reply-To: <93774@nixpkgs.nixlore.dev>
References: <93774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93774#issuecomment-664591504
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For 20.03, I would say a `warn` is enough. It leaves the possibility open to postpone (manual) configuration changes until 20.09. It should be only `s/riot/element/g` but you never know.
For 20.09 the `riot-*` options should be removed completely.
