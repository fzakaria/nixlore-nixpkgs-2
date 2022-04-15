From: "ipochto" <ipochto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.interfaces.<name>.ipv4.routes makes network-addresses-<name>.service fail on boot
Date: Fri, 15 Apr 2022 12:57:25 +0000
Message-ID: <162260.c1100089064@nixpkgs.nixlore.dev>
In-Reply-To: <162260@nixpkgs.nixlore.dev>
References: <162260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162260#issuecomment-1100089064
X-GitHub-Login: ipochto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is adding `sleep 2s &&` into the service script will be correct?
*Faced the same problem in the `network-setup-start`. Adding `sleep` solved the problem, but not sure if it's correct way.
