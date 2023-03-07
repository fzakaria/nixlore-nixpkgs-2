From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostname --fqdn broken when enableIPv6 = false
Date: Tue, 07 Mar 2023 12:17:24 +0000
Message-ID: <196934.c1458073044@nixpkgs.nixlore.dev>
In-Reply-To: <196934@nixpkgs.nixlore.dev>
References: <196934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196934#issuecomment-1458073044
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, setting `services.nscd.enableNsncd` to `false` seems to resolve this issue.

cc @flokli
