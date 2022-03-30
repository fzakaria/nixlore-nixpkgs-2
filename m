From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cupy: fix broken
Date: Wed, 30 Mar 2022 11:22:17 +0000
Message-ID: <166276.c1083006295@nixpkgs.nixlore.dev>
In-Reply-To: <166276@nixpkgs.nixlore.dev>
References: <166276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166276#issuecomment-1083006295
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a reason to use cudatoolkit\_11\_4 instead of cudatoolkit\_11\_5?  

@samuela the reason was that some packages were not available with 11.4, but I can bump to 11.5 accordingly
