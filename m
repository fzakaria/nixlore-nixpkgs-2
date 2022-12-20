From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/git: add extraConfig option
Date: Tue, 20 Dec 2022 22:56:37 +0000
Message-ID: <207049.c1360419296@nixpkgs.nixlore.dev>
In-Reply-To: <207049@nixpkgs.nixlore.dev>
References: <207049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207049#issuecomment-1360419296
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the include comes before, you are unable to overwrite options in the global config from that include.

*edit*: more specifically, you _can_ overwrite _some_ options, but not anything that comes _after_ "include". Which seems to be an anti-feature to me.
