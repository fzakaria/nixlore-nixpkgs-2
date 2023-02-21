From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS channels very slow on IPv6 network
Date: Tue, 21 Feb 2023 16:08:56 +0000
Message-ID: <217137.c1438740054@nixpkgs.nixlore.dev>
In-Reply-To: <217137@nixpkgs.nixlore.dev>
References: <217137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217137#issuecomment-1438740054
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interesting is also that http responds faster than https.

because it just responds with a Location header aka redirect instead of content. Add -L to curl to follow redirects.
