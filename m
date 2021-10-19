From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phppgadmin: init at 7.13.0; nixos/phppgadmin: added phppgadmin module using php-fpm and nginx
Date: Tue, 19 Oct 2021 01:48:30 +0000
Message-ID: <115328.c946298800@nixpkgs.nixlore.dev>
In-Reply-To: <115328@nixpkgs.nixlore.dev>
References: <115328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115328#issuecomment-946298800
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I spent some time trying to get rid of using mkDefault

The issue is `mkForce`, not `mkDefault`.
