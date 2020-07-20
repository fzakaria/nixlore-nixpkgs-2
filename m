From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch kills bluetooth keyboard
Date: Mon, 20 Jul 2020 14:04:06 +0000
Message-ID: <93461.c661060245@nixpkgs.nixlore.dev>
In-Reply-To: <93461@nixpkgs.nixlore.dev>
References: <93461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93461#issuecomment-661060245
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In any case, I think the service shouldn't be restarted by a `nixos-rebuild switch`. I know there are exclusion because I noticed a message like "Not restarting the following services: display-manager ...", but I don't know how that works.
