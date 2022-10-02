From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pgadmin-6.13 failed to build
Date: Sun, 02 Oct 2022 16:31:49 +0000
Message-ID: <194094.c1264682616@nixpkgs.nixlore.dev>
In-Reply-To: <194094@nixpkgs.nixlore.dev>
References: <194094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194094#issuecomment-1264682616
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed in current master. This is due to an update in `azure-mgmt-subscription`. The related PR is #193926. Also `pgadmin` got an update to 6.14 and a fix due to another python update see #192615 

Please see [here](https://nixpk.gs/pr-tracker.html?pr=193926) and [here](https://nixpk.gs/pr-tracker.html?pr=192615) as to when those get merged to `unstable`
