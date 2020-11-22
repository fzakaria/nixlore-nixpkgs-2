From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bear fails to build
Date: Sun, 22 Nov 2020 00:07:37 +0000
Message-ID: <103929.c731655968@nixpkgs.nixlore.dev>
In-Reply-To: <103929@nixpkgs.nixlore.dev>
References: <103929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103929#issuecomment-731655968
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this was fixed somewhere between commit 87e9b49fc785a6ff20080a1c80b35dfb95c8c222 and 7bea3c7976aa6cb4f9c3614bda2dbbe6dd18dc9b: https://hydra.nixos.org/build/131015808.

**EDIT**: After doing a git bisect I found it was fixed in commit ba322dcb497.
