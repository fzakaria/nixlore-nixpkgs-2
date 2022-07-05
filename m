From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radioboat: init at 0.2.1
Date: Tue, 05 Jul 2022 00:12:17 +0000
Message-ID: <179893.c1174469184@nixpkgs.nixlore.dev>
In-Reply-To: <179893@nixpkgs.nixlore.dev>
References: <179893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179893#issuecomment-1174469184
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't you want to patch the [version](https://github.com/slashformotion/radioboat/blob/10e8d1e5d80034487666d8d9d7d0f97e53ee0872/cmd/root.go#L24) out as well so that the program will print out the correct one? We probably should also notify upstream that the version will always say `v0.0.1` regardless.
