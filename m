From: "camelpunch" <camelpunch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] microdude: init at 2.3
Date: Thu, 02 Mar 2023 11:31:35 +0000
Message-ID: <219003.c1451721882@nixpkgs.nixlore.dev>
In-Reply-To: <219003@nixpkgs.nixlore.dev>
References: <219003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219003#issuecomment-1451721882
X-GitHub-Login: camelpunch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps @dagargo themself could shed some light. I'm not a regular Python programmer and am getting very confused by Python's various packaging systems and which one is best to use nowadays. Problems I've encountered so far:

- microdude packaging is a mix of distutils and setuptools. I get warnings about these being mixed.
- When I try to switch to just distutils or just setuptools, I get errors relating to missing aspects of either system.
- There are some hardcoded paths in the Makefile. Perhaps these paths could be adapted to use `PREFIX` etc?
