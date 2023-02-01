From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: package all supported versions
Date: Wed, 01 Feb 2023 15:20:23 +0000
Message-ID: <213943.c1412238055@nixpkgs.nixlore.dev>
In-Reply-To: <213943@nixpkgs.nixlore.dev>
References: <213943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213943#issuecomment-1412238055
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks great!

For a start, I can branch versions as:
- older versions that already exist in nixpkgs and works
- update script and tests disabled for older versions
- will keep update script and tests as it is now for 1_26 (will be rolling releases)

Update script will need to be updated, to accommodate new folder structure for new versions and see edge cases.

~~Should I add you as a K3s maintainer?~~ Can't because you are not a maintainer yet.

Note: I might help get this going but I have no interest in stable releases. I don't use stable at all. Just unstable.
