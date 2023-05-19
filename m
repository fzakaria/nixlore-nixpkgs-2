From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.google-auth: 2.17.3 -> 2.18.1
Date: Fri, 19 May 2023 17:00:25 +0000
Message-ID: <232663.c1554929708@nixpkgs.nixlore.dev>
In-Reply-To: <232663@nixpkgs.nixlore.dev>
References: <232663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232663#issuecomment-1554929708
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This broke build of various python3Packages.google-cloud-*

Sorry,my bad. The changelog didn't mention breaking changes and I let the commit log fool me with `pin urllib3 < 2.0 to avoid breaking changes`.

#232752 or #232850 would both solve the issue at hand.
