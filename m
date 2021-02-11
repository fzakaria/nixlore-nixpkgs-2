From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmysqlconnectorcpp: 8.0.21 -> 8.0.22
Date: Thu, 11 Feb 2021 06:26:33 +0000
Message-ID: <110154.r588270560@nixpkgs.nixlore.dev>
In-Reply-To: <110154@nixpkgs.nixlore.dev>
References: <110154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110154#pullrequestreview-588270560
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes look okay: https://dev.mysql.com/doc/relnotes/connector-cpp/en/news-8-0-22.html

Binary distribution now ships plug-ins and and users will have to set path to them as if they want to use LDAP since it cannot really be installed to this package (where it will likely look for plug-ins).

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
