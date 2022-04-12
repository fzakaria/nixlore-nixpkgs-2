From: "getkey" <getkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hardware: set enableRedistributableFirmware if enableAllFirmware is set
Date: Tue, 12 Apr 2022 18:34:48 +0000
Message-ID: <163014.c1097061154@nixpkgs.nixlore.dev>
In-Reply-To: <163014@nixpkgs.nixlore.dev>
References: <163014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163014#issuecomment-1097061154
X-GitHub-Login: getkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that would make more sense. We would also need to enforce that, if `enableAllFirmware` is `true`, `enableRedistributableFirmware` cannot be manually set to `false`. And I don't know the nix language enough to be able to do that. :sweat_smile:
