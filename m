From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netclient: No support for DNS due to requiring modification of /etc/hosts
Date: Fri, 26 Jan 2024 14:43:57 +0000
Message-ID: <260817.c1912178910@nixpkgs.nixlore.dev>
In-Reply-To: <260817@nixpkgs.nixlore.dev>
References: <260817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260817#issuecomment-1912178910
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: solved DNS completely server-side without any client-side config (wired up CoreDNS as `NS` record)
https://github.com/NixOS/nixpkgs/pull/283768#issuecomment-1912175838
