From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundconverter: init at 4.0.3
Date: Thu, 30 Dec 2021 16:16:53 +0000
Message-ID: <152733.c1003094373@nixpkgs.nixlore.dev>
In-Reply-To: <152733@nixpkgs.nixlore.dev>
References: <152733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152733#issuecomment-1003094373
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your error looks related to this:
https://nixos.wiki/wiki/Packaging/Python#ModuleNotFoundError:_No_module_named_.27pkg_resources.27

It's suggested to add `setuptools` to `propagatedBuildInputs`.
