From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: yadm
Date: Mon, 12 Sep 2022 20:13:25 +0000
Message-ID: <190800.c1244356140@nixpkgs.nixlore.dev>
In-Reply-To: <190800@nixpkgs.nixlore.dev>
References: <190800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190800#issuecomment-1244356140
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Samisafool If the YADM bump isn't urgent for you, I'm going to see if I can fix the underlying issue in resholve's Nix API, get that updated, and then wait a few days before bumping YADM. 

(I hadn't noticed the bump because I was expecting the package-bumping bot to ping me if there was one--but the same problem in resholve's API also seems to break the bumping bot. Since I know we have a valid test case, I'm hoping to use it to confirm the change.)
