From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxidized: 0.26.3 -> 0.29.1
Date: Fri, 26 May 2023 09:55:15 +0000
Message-ID: <234001.c1564129140@nixpkgs.nixlore.dev>
In-Reply-To: <234001@nixpkgs.nixlore.dev>
References: <234001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234001#issuecomment-1564129140
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oookay, I found out that the rubygems-version of `oxidized-script` was not up2date and so now we use the latest source version and it seems to work fine. So no splitting is necessary. I have now also fixed the executable names.
