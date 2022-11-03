From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss_pam_ldapd: switch to python3
Date: Thu, 03 Nov 2022 10:52:57 +0000
Message-ID: <170420.c1301925652@nixpkgs.nixlore.dev>
In-Reply-To: <170420@nixpkgs.nixlore.dev>
References: <170420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170420#issuecomment-1301925652
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``result/share/nslcd-utils/getent.py`` contains a ``print()`` and no future import.
