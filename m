From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [21.05] nss: 3.64 -> 3.68.1; nss_latest: 3.71 -> 3.73; xmlsec: 1.2.31 -> 1.2.32; nss_3_53: mark vulnerable
Date: Thu, 02 Dec 2021 00:58:03 +0000
Message-ID: <148225.c984195201@nixpkgs.nixlore.dev>
In-Reply-To: <148225@nixpkgs.nixlore.dev>
References: <148225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148225#issuecomment-984195201
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NSS 3.68 wanted a newer NSPR version, though it didn't fail to build, so I backported those as well.

Will also add nss_latest bump in a bit, Thunderbird 91 ESR uses that.
