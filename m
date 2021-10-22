From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresqlPackages.age fails to build: error: void value not ignored as it ought to be
Date: Fri, 22 Oct 2021 01:49:00 +0000
Message-ID: <142427.c949193478@nixpkgs.nixlore.dev>
In-Reply-To: <142427@nixpkgs.nixlore.dev>
References: <142427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142427#issuecomment-949193478
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

postgresqlPackages.age fails because currently only supports PostgreSQL 11 https://github.com/apache/incubator-age/issues/127#issuecomment-937982164
