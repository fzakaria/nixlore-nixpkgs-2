From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: writeResholve and writeResholveBin
Date: Sat, 18 Sep 2021 16:51:18 +0000
Message-ID: <138442.c922338781@nixpkgs.nixlore.dev>
In-Reply-To: <138442@nixpkgs.nixlore.dev>
References: <138442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138442#issuecomment-922338781
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I understand that your are busy but I figured that starting the discussion to collect the use cases would be useful. In my case the most common use case is. `systemd.services.foo.serviceConfig.ExecStart = pkgs.writeResholveBin "foo" { ... } '' echo "Hello" ''`
