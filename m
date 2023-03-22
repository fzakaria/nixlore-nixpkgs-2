From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vhdl-ls: init at 0.64.0
Date: Wed, 22 Mar 2023 14:53:48 +0000
Message-ID: <222395.c1479714571@nixpkgs.nixlore.dev>
In-Reply-To: <222395@nixpkgs.nixlore.dev>
References: <222395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222395#issuecomment-1479714571
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review comments. I'm familiar with the `with` anti-pattern. I think it's legit to use it only on `meta`, so I took your advice and kept it only for the `maintainers` attribute.
