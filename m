From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Enable networkd by default
Date: Mon, 09 Oct 2023 17:12:15 +0000
Message-ID: <202488.c1753374864@nixpkgs.nixlore.dev>
In-Reply-To: <202488@nixpkgs.nixlore.dev>
References: <202488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202488#issuecomment-1753374864
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re containers: if it's about DNS, you'll most likely need sth. like `networking.useHostResolvConf = !hostConfig.networking.useNetworkd;`.

"issues with NixOS container connectivity" is rather vague, so that's just a wild guess.

Even the existing container subsystem works surprisingly well with networkd I discovered over the last months.

EDIT: OK, seems as if the issue was found already. The message appeared right after I submitted, thanks GitHub :upside_down_face:
