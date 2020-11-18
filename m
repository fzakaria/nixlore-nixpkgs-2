From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.psycopg2: document pypy incompatibility
Date: Wed, 18 Nov 2020 15:21:58 +0000
Message-ID: <104151.c729750892@nixpkgs.nixlore.dev>
In-Reply-To: <104151@nixpkgs.nixlore.dev>
References: <104151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104151#issuecomment-729750892
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PyPy and extension modules don't work well together. Things have been changing, but as far as I know it still does not work very well or performant, hence the CFFI port.

That commit is 5 years ago, things were quite different then. Especially regarding PyPy.
