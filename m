From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rustracer` fails to build on unstable
Date: Sun, 18 Apr 2021 10:00:05 +0000
Message-ID: <119155.c821966365@nixpkgs.nixlore.dev>
In-Reply-To: <119155@nixpkgs.nixlore.dev>
References: <119155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119155#issuecomment-821966365
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume this is because the `cargoSha256` already points to an existing store-path in your local store. You'll probably have to set it to an empty value first (`lib.fakeSha256`).
