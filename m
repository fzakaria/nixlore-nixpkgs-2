From: "getkey" <getkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hardware: set enableRedistributableFirmware if enableAllFirmware is set
Date: Fri, 22 Apr 2022 15:28:13 +0000
Message-ID: <163014.c1106626087@nixpkgs.nixlore.dev>
In-Reply-To: <163014@nixpkgs.nixlore.dev>
References: <163014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163014#issuecomment-1106626087
X-GitHub-Login: getkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done. It's not exactly what I had in mind though: I think the case where `enableAllFirmware` = `true` **and** `enableRedistributableFirmware` = `false` should raise an error.
