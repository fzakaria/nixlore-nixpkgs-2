From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netdata-go-d-plugin: 0.50.0 -> 0.51.2 + expose
Date: Wed, 01 Mar 2023 11:52:01 +0000
Message-ID: <218980.c1449994041@nixpkgs.nixlore.dev>
In-Reply-To: <218980@nixpkgs.nixlore.dev>
References: <218980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218980#issuecomment-1449994041
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally, this fixes the shebangs in libexec so that the cgroups plugin works. Should this go in a separate PR?

Also, I'm adding bash to buildInputs for this, but I assume that means it also replaces the nativeBuildInputs bash, thus breaking cross builds? Is there a better approach?
