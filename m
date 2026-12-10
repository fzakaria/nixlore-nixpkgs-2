From: "daniellaing" <daniellaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librelp: 1.12.0 -> 1.15.0
Date: Thu, 10 Dec 2026 10:35:44 +0000
Message-ID: <597896.c7583136812@nixpkgs.nixlore.dev>
In-Reply-To: <597896@nixpkgs.nixlore.dev>
References: <597896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597896#issuecomment-7583136812
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210103544.ZKmIpRhewoNXsbYdMgYROh4D2o8wGOd1SHw7h8cefUc@z>

The `meta.homepage` looks to be the correct one (https://www.librelp.com/), the link in the GitHub repo gives a 404.

The CVE was fixed in 1.14.0, see rsyslog/librelp#326

License was changed in 1.15.0, see rsyslog/librelp#345

The [release notes](https://github.com/rsyslog/librelp/releases/tag/v1.15.0) state that the behaviour changes are backwards compatible.
Version 2.0.0 was released 2 days ago, which drops support for older OpenSSL and
GnuTLS versions. I expect the bot will update this PR soon.
