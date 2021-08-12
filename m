From: "reedrw" <reedrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pkgs/*: add version to the name/store path of several buildFHSUserEnv packages
Date: Thu, 12 Aug 2021 20:37:42 +0000
Message-ID: <133591.c897951311@nixpkgs.nixlore.dev>
In-Reply-To: <133591@nixpkgs.nixlore.dev>
References: <133591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133591#issuecomment-897951311
X-GitHub-Login: reedrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand the rationale behind this change, but it has the unintended affect of changing the name of the resultant executable as the `buildFHSUserEnv`'s `name` argument also provides the executable name. For example `./result/bin/anki-bin` is instead `./result/bin/anki-bin-2.1.46`. Perhaps it would be more appropriate to change `buildFHSUserEnv` itself to allow maintainers to set the executable name as they please, though that might have its own unintended consequences
