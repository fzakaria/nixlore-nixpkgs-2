From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problems with tailscale and MagicDNS
Date: Mon, 07 Aug 2023 23:43:28 +0000
Message-ID: <247377.c1668711397@nixpkgs.nixlore.dev>
In-Reply-To: <247377@nixpkgs.nixlore.dev>
References: <247377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247377#issuecomment-1668711397
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I resolved the issue! There was in fact nothing wrong, I just didn't realize that all the devices had to be in different namespaces in order to be able to talk to each other via direct hostnames. Now that I have them all under the same namespace/user, it all works fine. Thanks for the help, sorry for the trouble!
