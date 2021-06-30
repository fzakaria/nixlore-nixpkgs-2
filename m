From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.parsedatetime: skip impure tests
Date: Wed, 30 Jun 2021 16:36:29 +0000
Message-ID: <128781.c871559891@nixpkgs.nixlore.dev>
In-Reply-To: <128781@nixpkgs.nixlore.dev>
References: <128781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128781#issuecomment-871559891
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried making the requested changes.  However, with pytestCheckHook and related configuration, no test suite is discovered at all.  I'm not really sure why.  I think I did what the documentation recomends.
