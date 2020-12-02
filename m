From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] q-text-as-data: 1.7.4 -> 2.0.19
Date: Wed, 02 Dec 2020 21:32:48 +0000
Message-ID: <105681.c737509010@nixpkgs.nixlore.dev>
In-Reply-To: <105681@nixpkgs.nixlore.dev>
References: <105681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105681#issuecomment-737509010
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please disable the tests and add an pythonImportsCheck.

I disabled the tests with `doCheck = false;`, but there is no module to import as this thing is just one big python file...
