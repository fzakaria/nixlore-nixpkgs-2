From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: auto-update
Date: Tue, 19 Apr 2022 22:05:57 +0000
Message-ID: <169045.c1103214987@nixpkgs.nixlore.dev>
In-Reply-To: <169045@nixpkgs.nixlore.dev>
References: <169045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169045#issuecomment-1103214987
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What does that temporary patch exactly do, and why is it needed?

Please take a look at the issue #168981 description, after the default nixpkgs part. Without it, the update script always fails since that one package has no `metadata.json`.
