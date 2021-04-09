From: "ilian" <ilian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bonzomatic: 2018-03-29 -> 2021-03-07
Date: Fri, 09 Apr 2021 12:17:57 +0000
Message-ID: <118602.c816641817@nixpkgs.nixlore.dev>
In-Reply-To: <118602@nixpkgs.nixlore.dev>
References: <118602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118602#issuecomment-816641817
X-GitHub-Login: ilian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the update!
I have launched the executable in a directory outside of `${pname}/share/bonzomatic/` and it launched with default options. It seems that we don't have to provide any default configuration file for Bonzomatic to launch thanks to improvements such as Gargaj/Bonzomatic#120 since the introduction of bonzomatic to nixpkgs.
I think we can safely omit the sample `config.json` file and the sample font from this PR.
