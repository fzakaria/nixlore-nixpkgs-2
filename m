From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gfal2: init at 2.22.2; gfal2-python: init at 1.12.2; gfal2-util: init at 1.8.1
Date: Sat, 11 Nov 2023 09:26:58 +0000
Message-ID: <200100.c1806762437@nixpkgs.nixlore.dev>
In-Reply-To: <200100@nixpkgs.nixlore.dev>
References: <200100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200100#issuecomment-1806762437
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason, `gfal2-python` doesn't compile against Python 3.11. What should we do then?

Update: Just mark it broken against Python 3.11 and later, and use `python310Packages.gfal2-python` to build `gfal2-util` before the breakage of `python3Packages.gfal2-python` is fixed.
