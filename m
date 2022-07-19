From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unifi-protect-backup: init at 0.7.1
Date: Tue, 19 Jul 2022 22:48:42 +0000
Message-ID: <181921.r1044168132@nixpkgs.nixlore.dev>
In-Reply-To: <181921@nixpkgs.nixlore.dev>
References: <181921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181921#pullrequestreview-1044168132
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Either add `checkInputs = [ pytestCheckHook ];` for future use, given that a tests file exists, but no useful tests do, or set `doCheck = false;`.
