From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python311Packages.skia-python: init at 87.5
Date: Mon, 01 May 2023 12:43:36 +0000
Message-ID: <229279.c1529675486@nixpkgs.nixlore.dev>
In-Reply-To: <229279@nixpkgs.nixlore.dev>
References: <229279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229279#issuecomment-1529675486
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @orivej for the asesprite changes. I tested that `asesprite.overrideAttrs(oldAttrs: { unfree = true; })` still builds and runs with these changes applied.
