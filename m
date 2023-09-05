From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-cloud-sdk-gce: install fails on python38 not supported by numpy
Date: Tue, 05 Sep 2023 09:04:47 +0000
Message-ID: <252234.c1706228266@nixpkgs.nixlore.dev>
In-Reply-To: <252234@nixpkgs.nixlore.dev>
References: <252234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252234#issuecomment-1706228266
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why are you using python 3.8? The default python version is 3.10 and will be going up to 3.11 in the near future.
The error log says that numpy does not support python 3.8 anymore.
