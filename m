From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing is broken in stable
Date: Fri, 10 Jul 2020 13:49:32 +0000
Message-ID: <92271.c656686832@nixpkgs.nixlore.dev>
In-Reply-To: <92271@nixpkgs.nixlore.dev>
References: <92271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92271#issuecomment-656686832
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse well it depends on the usecase. the service can only be run once per system. I use it to manage a lot of different users at the same time. So home-manager wouldn't fit my usecase.

porting it to home-manager should be possible if people want to run it as their own user. sadly code would be duplicated in both projects then.
