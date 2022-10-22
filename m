From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 1.8.4 -> 1.8.6
Date: Sat, 22 Oct 2022 13:04:51 +0000
Message-ID: <192766.c1287785574@nixpkgs.nixlore.dev>
In-Reply-To: <192766@nixpkgs.nixlore.dev>
References: <192766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192766#issuecomment-1287785574
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe 1.8.5 is enough, it supposedly fixes a CVE https://repology.org/project/fwupd/cves?version=1.8.4

**Edit:** Actually, nevermind. I do not think we are affected ­– the `/etc/fwupd/redfish.conf` config is not writeable.
