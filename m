From: "cidkidnix" <cidkidnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux_testing_bcachefs: 5.3 -> 5.7
Date: Tue, 30 Jun 2020 02:29:05 +0000
Message-ID: <91749.c651482712@nixpkgs.nixlore.dev>
In-Reply-To: <91749@nixpkgs.nixlore.dev>
References: <91749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91749#issuecomment-651482712
X-GitHub-Login: cidkidnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated bcachefs-tools to the latest working commit, the latest commit works in theory but a pytest that fails, makes it fail to build even though it's non fatal, I also updated the kernel commit for some improvements that just got pushed. The IOCTL error seems to be a literal issue with bcachefs
