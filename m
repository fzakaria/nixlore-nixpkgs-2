From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: mangohud stopped working with soldier runtime beta
Date: Fri, 17 Feb 2023 14:53:07 +0000
Message-ID: <213366.c1434756390@nixpkgs.nixlore.dev>
In-Reply-To: <213366@nixpkgs.nixlore.dev>
References: <213366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213366#issuecomment-1434756390
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@smcv thanks for the insight, this is extremely valuable information!

@hw-lunemann sure!

If we need all mesa deps anyways, we should probably simply do `multiPkgs = [ ... ] ++ mesa.buildInputs ++ mesa.propagatedBuildInputs ...`.
