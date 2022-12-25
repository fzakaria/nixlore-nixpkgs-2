From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unifi7: 7.2.92 -> 7.2.95
Date: Sun, 25 Dec 2022 11:07:07 +0000
Message-ID: <202473.c1364663833@nixpkgs.nixlore.dev>
In-Reply-To: <202473@nixpkgs.nixlore.dev>
References: <202473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202473#issuecomment-1364663833
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for late answer -- I'm not sure if backporting is worth it, since people wanting to use newer Unifi on older systems can just fetch second, newer nixpkgs and use `services.unifi.unifiPackage = newerNixpkgs.unifi7;` without affecting anything else in the system, right? 👀
