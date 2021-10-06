From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: 1.21.4+k3s1 -> 1.22.2+k3s2
Date: Wed, 06 Oct 2021 12:22:46 +0000
Message-ID: <140712.c936133129@nixpkgs.nixlore.dev>
In-Reply-To: <140712@nixpkgs.nixlore.dev>
References: <140712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140712#issuecomment-936133129
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer to delay this manual upgrade. Because K3s now has an updateScript which is still broken. If we do this manual upgrade, we wouldn't know for sure if the script is working until next release. So it's better to fix the script instead of dealing with side effects. Feel free to propose any fix for the script. 
This is high on my priority list and will get sorted out. K3s will be updated as soon as the script is fixed.
