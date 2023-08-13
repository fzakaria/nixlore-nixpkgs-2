From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dart-sass: 1.64.1 -> 1.65.1
Date: Sun, 13 Aug 2023 16:27:24 +0000
Message-ID: <248545.c1676405359@nixpkgs.nixlore.dev>
In-Reply-To: <248545@nixpkgs.nixlore.dev>
References: <248545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248545#issuecomment-1676405359
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like `vendorHash` needs to be updated.

Yep, I fell for the old FOD switcheroo. Didn't realize `vendorHash` could be affected by other fields than `pubspecLockFile`.
