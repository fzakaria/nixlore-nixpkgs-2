From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gomobile: init at 2020-06-22
Date: Fri, 19 Mar 2021 09:12:24 +0000
Message-ID: <116747.c802674895@nixpkgs.nixlore.dev>
In-Reply-To: <116747@nixpkgs.nixlore.dev>
References: <116747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116747#issuecomment-802674895
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing I worry about is that as shown in https://github.com/NixOS/nixpkgs/pull/116747#issuecomment-801988941 the Android env requires `includeNDK = true`, and possibly even `ndkVersion = "21.3.6528147"` since `22.x` breaks builds.

Not sure if I should somehow provide an adjusted Android env already, or should I just stick to the default `androidenv.androidPkgs_9_0` and leave that to the user? If I leave that to the user how should I document it?

Edit: I guess I could add `assert` statements to check for NDK being enabled?
