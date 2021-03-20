From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] pythonPackages.graphite-web: update dependencies
Date: Sat, 20 Mar 2021 21:06:20 +0000
Message-ID: <117056.c803463212@nixpkgs.nixlore.dev>
In-Reply-To: <117056@nixpkgs.nixlore.dev>
References: <117056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117056#issuecomment-803463212
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `pythonImportsCheck = [ "graphite" ];` will work, based on [this](https://github.com/graphite-project/graphite-web/blob/master/setup.py#L93).
