From: "the-argus" <the-argus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 389-ds-base: 2.3.0 -> 2.3.1
Date: Wed, 11 Jan 2023 15:36:27 +0000
Message-ID: <210167.c1378969009@nixpkgs.nixlore.dev>
In-Reply-To: <210167@nixpkgs.nixlore.dev>
References: <210167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210167#issuecomment-1378969009
X-GitHub-Login: the-argus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to update the cargodeps hash lol

``sha256-C7HFv6tTBXoi0a1yEQeGjcKjruvBrm/kiu5zgUUTse0=`` is the correct one for this new version. After you do that, everything should work, the build succeeded when I changed that on my end. I have no clue why updating the version number didn't change the hash of ``src`` though?
