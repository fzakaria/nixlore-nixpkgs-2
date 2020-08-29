From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] databricks-connect: init at 7.1.0
Date: Sat, 29 Aug 2020 23:35:13 +0000
Message-ID: <96638.c683353381@nixpkgs.nixlore.dev>
In-Reply-To: <96638@nixpkgs.nixlore.dev>
References: <96638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96638#issuecomment-683353381
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if it's only meant to be used from the cli, please use https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonapplication-function as this allows for separation of python environments

EDIT:
an example is ansible https://github.com/NixOS/nixpkgs/pull/95683 , where it's available both as a python package and as a cli utility
