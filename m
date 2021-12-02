From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [21.05] nss: 3.64 -> 3.68.1; nss_latest: 3.71 -> 3.73; xmlsec: 1.2.31 -> 1.2.32; nss_3_53: mark vulnerable
Date: Thu, 02 Dec 2021 01:05:44 +0000
Message-ID: <148225.c984198711@nixpkgs.nixlore.dev>
In-Reply-To: <148225@nixpkgs.nixlore.dev>
References: <148225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148225#issuecomment-984198711
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm actually I'm noticing thunderbird-78 and xmlsec both require nss_3_53, which would be vulnerable I guess… maybe the best bet here would be to just add a `knownVulnerabilities` to `nss_3_53`? As there's probably not much we can do for programs that explicitly reject nss versions older than the minimum patched version
