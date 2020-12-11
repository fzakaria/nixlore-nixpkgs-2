From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Plasma 5.20
Date: Fri, 11 Dec 2020 22:11:52 +0000
Message-ID: <104810.c743454024@nixpkgs.nixlore.dev>
In-Reply-To: <104810@nixpkgs.nixlore.dev>
References: <104810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104810#issuecomment-743454024
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the SDDM theme by installing `kirigami2`. In the longer term, we should add an SDDM wrapper so that we don't have to keep doing this.

I have narrowed down the problem with wireless networks to `kwallet`. I am not able to open the wallet to connect to wireless networks.
