From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LDAP: NSLCD.conf File not generated if extraConfig more than one line long
Date: Thu, 30 Jun 2022 02:32:27 +0000
Message-ID: <179641.c1170681906@nixpkgs.nixlore.dev>
In-Reply-To: <179641@nixpkgs.nixlore.dev>
References: <179641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179641#issuecomment-1170681906
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for bothering you Robert.

That command did tell me what was going wrong. I had some syntax troubles in my extraConfig which would prevent the systemd service from starting, resulting in no /run/nslcd

Closing.
