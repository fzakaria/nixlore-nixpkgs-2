From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.lmtpd: upgrade to Python 3
Date: Sun, 27 Sep 2020 12:57:36 +0000
Message-ID: <98928.c699632247@nixpkgs.nixlore.dev>
In-Reply-To: <98928@nixpkgs.nixlore.dev>
References: <98928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98928#issuecomment-699632247
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We tend to do this through simply adding `disabled = !isPy3k;`.
