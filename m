From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/version: Warn about using the default of system.stateVersion
Date: Mon, 24 May 2021 14:40:52 +0000
Message-ID: <124261.r666828846@nixpkgs.nixlore.dev>
In-Reply-To: <124261@nixpkgs.nixlore.dev>
References: <124261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124261#pullrequestreview-666828846
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This also throws a warning for all(?) NixOS tests. 

I see a two of solutions:

* Explicitly set `stateVersion` to the old default in the test builder
* Add an option to specify that the system is only short-lived and should therefore not get this warning.

(+1 for the idea tho 👍🏻)
