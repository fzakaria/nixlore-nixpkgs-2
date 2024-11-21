From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: added patch for declarative extension installation
Date: Thu, 21 Nov 2024 23:16:36 +0000
Message-ID: <188086.c2492546821@nixpkgs.nixlore.dev>
In-Reply-To: <188086@nixpkgs.nixlore.dev>
References: <188086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188086#issuecomment-2492546821
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have any references for the layout of the directory?

https://developer.chrome.com/docs/extensions/how-to/distribute/install-extensions#preference-linux

**EDIT** but also, have you tried replicating the layout from `~/.config/chromium/Default/Extensions`? i.e. `<ext-id>/<ext-version>/<content>`?
