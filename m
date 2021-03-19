From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk14: init (restore)
Date: Fri, 19 Mar 2021 15:06:54 +0000
Message-ID: <116882.c802901204@nixpkgs.nixlore.dev>
In-Reply-To: <116882@nixpkgs.nixlore.dev>
References: <116882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116882#issuecomment-802901204
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We shouldn't be packaging Java 14 (at least not while marking it as insecure) - it stopped getting security updates in September 2020.

According to their website, logstash should work with openjdk11 too. (which still gets security updates till October 2024 (for AdoptOpenJDK).

@roberth which other packages regressed? I'd prefer if we'd use jdk 11 for those instead of re-introducing an insecure JDK version.

Also cc @jerith666 due to 13e3d2bc4bcef95e2ac0f1bb90581066f2e71b71.
