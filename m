From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/buildbot: pin sqlalchemy at 1.4.47
Date: Fri, 07 Apr 2023 18:12:01 +0000
Message-ID: <225056.c1500520098@nixpkgs.nixlore.dev>
In-Reply-To: <225056@nixpkgs.nixlore.dev>
References: <225056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225056#issuecomment-1500520098
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did something similar but moved buildbot out of python-modules and converted it into an application so that the overwritten sqlalchemy does not propagate to other packages: https://github.com/NixOS/nixpkgs/pull/225195
