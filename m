From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir_1_13: init at 1.13.0
Date: Mon, 06 Dec 2021 23:59:50 +0000
Message-ID: <148619.c987388847@nixpkgs.nixlore.dev>
In-Reply-To: <148619@nixpkgs.nixlore.dev>
References: <148619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148619#issuecomment-987388847
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pleroma also uses other packages from beamPackages, although I don't know if they depend on elixir. I think we should add a way to get a custom version of beamPackages with a different elixir version. Otherwise we will just have to add more overrides to change each package's elixir version, or we will pull two elixir versions in the closure.
