From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NSS patch 'nss-3.15.4-pem-support-20140109.patch.xz' URL is a 404
Date: Thu, 18 Aug 2022 17:08:47 +0000
Message-ID: <187314.c1219732226@nixpkgs.nixlore.dev>
In-Reply-To: <187314@nixpkgs.nixlore.dev>
References: <187314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187314#issuecomment-1219732226
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I propose we follow other distros and drop this patch entirely in favor of nss-pem (https://github.com/kdudka/nss-pem). Nothing should depend on this patched in functionality in NSS.

But who actually needs nss-pem?
