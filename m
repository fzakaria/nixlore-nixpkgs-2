From: "pborzenkov" <pborzenkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre-web: init at 0.6.11
Date: Sat, 27 Mar 2021 11:44:31 +0000
Message-ID: <113994.c808720016@nixpkgs.nixlore.dev>
In-Reply-To: <113994@nixpkgs.nixlore.dev>
References: <113994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113994#issuecomment-808720016
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hum that's nasty -- could we check (for example with calibredb, or simply with `test -d`) in preStart that the declaratively configured database is valid and if it is not make the service fail?
> something like
> ` test -d ${calibreLibrary} || { echo "invalid library at ${calibreLibrary}"; exit 1; }`

Done!
