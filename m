From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fancontrol: restart service after suspend
Date: Fri, 13 Jan 2023 11:49:10 +0000
Message-ID: <210417.c1381747538@nixpkgs.nixlore.dev>
In-Reply-To: <210417@nixpkgs.nixlore.dev>
References: <210417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210417#issuecomment-1381747538
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

would this not be done better with a systemd-suspend hook, possible even added to the lm_sensors package with a patch?
