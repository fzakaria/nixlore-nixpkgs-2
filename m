From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auth0-cli: init at 0.11.10
Date: Fri, 02 Sep 2022 19:51:17 +0000
Message-ID: <189335.c1235846771@nixpkgs.nixlore.dev>
In-Reply-To: <189335@nixpkgs.nixlore.dev>
References: <189335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189335#issuecomment-1235846771
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, upstream seems to be [disabling](https://github.com/auth0/auth0-cli/blob/main/.goreleaser.yml#L5) cgo, maybe we should do `CGO_ENABLED = 0;` too?
