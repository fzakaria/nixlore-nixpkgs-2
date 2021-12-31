From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcp: init at 0.4.0
Date: Fri, 31 Dec 2021 14:47:36 +0000
Message-ID: <152869.c1003393188@nixpkgs.nixlore.dev>
In-Reply-To: <152869@nixpkgs.nixlore.dev>
References: <152869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152869#issuecomment-1003393188
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This assertion](https://github.com/dennis-tra/pcp/blob/c7a005be81126a26c96c13409d3dfaba73f00ae4/pkg/dht/discoverer_test.go#L186-L187) fails [on darwin](https://logs.nix.ci/?key=nixos/nixpkgs.152869&attempt_id=39d48700-01b2-4dd7-bbea-e73c08a117cf), shall we disable it and/or report it to upstream?
