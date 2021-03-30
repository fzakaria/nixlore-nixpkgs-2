From: "pmeiyu" <pmeiyu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lm-sensors: Read system configuration files from /etc directory
Date: Tue, 30 Mar 2021 01:12:20 +0000
Message-ID: <117168.c809829517@nixpkgs.nixlore.dev>
In-Reply-To: <117168@nixpkgs.nixlore.dev>
References: <117168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117168#issuecomment-809829517
X-GitHub-Login: pmeiyu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar The `DESTDIR` issue has been resolved.  I have removed `DESTDIR` from `makeFlags` and moved `ETCDIR` into `installFlags`.  Would you mind have another look at this PR?
