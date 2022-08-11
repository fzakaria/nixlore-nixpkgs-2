From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python310Packages.psycopg: fails to install on darwin
Date: Thu, 11 Aug 2022 20:02:18 +0000
Message-ID: <185918.c1212432275@nixpkgs.nixlore.dev>
In-Reply-To: <185918@nixpkgs.nixlore.dev>
References: <185918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185918#issuecomment-1212432275
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error is not in pgcli but in psycopg which tries to import a .so which does not work under darwin.
