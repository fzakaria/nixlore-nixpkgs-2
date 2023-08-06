From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AdGuardHome does not start up after updating nixpkgs to e6ab469 (2023-07-29)
Date: Sun, 06 Aug 2023 10:50:06 +0000
Message-ID: <246461.c1666813076@nixpkgs.nixlore.dev>
In-Reply-To: <246461@nixpkgs.nixlore.dev>
References: <246461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246461#issuecomment-1666813076
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sjau Can you open a new issue and share the relevant config there? Because that should not happen, at least if you set `services.adguardhome.settings = null;`.
