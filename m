From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: 113.0.5672.126 -> 114.0.5735.90
Date: Mon, 05 Jun 2023 12:09:16 +0000
Message-ID: <235970.c1576668870@nixpkgs.nixlore.dev>
In-Reply-To: <235970@nixpkgs.nixlore.dev>
References: <235970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235970#issuecomment-1576668870
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It took me a while to understand what that code does but essentially its supposed to warn when there's an optional patch defined for a version that no package is affected by anymore

The same warning was wrongly used for releases newer than a certain version, there it's not really possible to have that warning
