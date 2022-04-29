From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: topgrade fails to build on darwin x86_64
Date: Fri, 29 Apr 2022 17:31:39 +0000
Message-ID: <170640.c1113556507@nixpkgs.nixlore.dev>
In-Reply-To: <170640@nixpkgs.nixlore.dev>
References: <170640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170640#issuecomment-1113556507
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sounds like #161561 because of `mac-notification-sys`. Parts of the "SDK" (actually mostly the source releases on Darwin) are brought in like other packages, by depending on expressions like `Libsystem`.
