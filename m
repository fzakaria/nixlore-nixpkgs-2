From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-smokeping-prober: init at 0.3.1 from git
Date: Tue, 29 Dec 2020 18:19:11 +0000
Message-ID: <107891.r559648405@nixpkgs.nixlore.dev>
In-Reply-To: <107891@nixpkgs.nixlore.dev>
References: <107891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107891#pullrequestreview-559648405
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tried it out on my Prometheus instance and smokeping worked perfectly. :+1: 

Also, successfully executed tests:
```
$ nix-build -vA pkgs.nixosTests.prometheus-exporters.smokeping
...
test script finished in 11.12s
```

Reviewed-by: urbas <urbas@users.noreply.github.com>
