From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwacom-surface: init at 2.4.0
Date: Wed, 22 Feb 2023 19:13:27 +0000
Message-ID: <217608.c1440655105@nixpkgs.nixlore.dev>
In-Reply-To: <217608@nixpkgs.nixlore.dev>
References: <217608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217608#issuecomment-1440655105
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you think it's a better idea to simply include these patches in our `libwacom`. That would reduce the number of rebuilds for people setting `libwacom = libwacom-surface` in an overlay.
