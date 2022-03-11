From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strawberry: build with libgpod
Date: Fri, 11 Mar 2022 08:08:07 +0000
Message-ID: <162952.c1064871623@nixpkgs.nixlore.dev>
In-Reply-To: <162952@nixpkgs.nixlore.dev>
References: <162952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162952#issuecomment-1064871623
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Adding close to 200MB for what's going to be a marginal user base doesn't really make sense to me.

Please guard it behind "withIpodSupport ? false" and at least anyone who wants this can get it but just has to wait a little longer.
