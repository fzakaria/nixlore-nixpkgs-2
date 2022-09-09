From: "gbpdt" <gbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.apache-airflow: bump to 2.3.4 and fix
Date: Fri, 09 Sep 2022 14:46:46 +0000
Message-ID: <188306.c1242067109@nixpkgs.nixlore.dev>
In-Reply-To: <188306@nixpkgs.nixlore.dev>
References: <188306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188306#issuecomment-1242067109
X-GitHub-Login: gbpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is ready to go.  The only thing I haven't addressed is the move to buildPythonApplication, since as I mentioned it's better for my use case at least to use airflow as a python package.  If people feel strongly about that I can address it, but I think a separate PR might better.
