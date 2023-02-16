From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] transmission_4: init at 4.0.3
Date: Thu, 16 Feb 2023 12:33:51 +0000
Message-ID: <215316.c1433019795@nixpkgs.nixlore.dev>
In-Reply-To: <215316@nixpkgs.nixlore.dev>
References: <215316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215316#issuecomment-1433019795
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: apparently `darwin.apple_sdk_11_0.callPackage` uses a newer sdk on darwin and is a noop otherwise?

Correct, it's needed for x86_64-darwin support specifically, as aarch64-darwin already uses a newer SDK.
