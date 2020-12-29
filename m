From: "hamburger1984" <hamburger1984@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] KDE Applications: 20.12.0, KDE Frameworks: 5.77, dependencies, patches
Date: Tue, 29 Dec 2020 20:08:38 +0000
Message-ID: <107666.c752225432@nixpkgs.nixlore.dev>
In-Reply-To: <107666@nixpkgs.nixlore.dev>
References: <107666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107666#issuecomment-752225432
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the fetch-kde-qt.sh script:
I reverted and tried to fetch srcs.nix for kde-frameworks, kde-applications, qt-5 and plasma5
* it's slow to fetch all source packages (some mirrors are probably doing some ratelimiting..)
* the hashes calculated by the previous script don't match the ones provided on the websites (is that just a different encoding of the same hash?)

for example:
![image](https://user-images.githubusercontent.com/438976/103310875-009f2680-4a19-11eb-8c2c-104aad8610ab.png)
![image](https://user-images.githubusercontent.com/438976/103310903-1a406e00-4a19-11eb-932b-adf4cc0050fd.png)

I'll include the revert and re-generated srcs.nix anyhow as my proposed script doesn't seem to gain too much love here ;-)
