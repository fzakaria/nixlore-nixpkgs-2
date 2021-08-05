From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 21.05: buildPythonApplication import conflict when two applications are built using different interpreter versions and same named dependencies
Date: Thu, 05 Aug 2021 12:32:54 +0000
Message-ID: <132761.c893421664@nixpkgs.nixlore.dev>
In-Reply-To: <132761@nixpkgs.nixlore.dev>
References: <132761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132761#issuecomment-893421664
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick response! :+1: 

What is your advice for me to solve the problem I'm having? Wait for that PR to land or can I employ some workaround in the meantime? 

The only solution/workaround I can come up on spontaneously is to overwrite `PYTHONPATH` in the executable wrapper to only include paths to the packages that were given inside `propagatedBuildInputs`.
