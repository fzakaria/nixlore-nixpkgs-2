From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/path/tests: Fix property tests when "-n" is generated
Date: Tue, 10 Jan 2023 15:59:59 +0000
Message-ID: <210042.c1377488330@nixpkgs.nixlore.dev>
In-Reply-To: <210042@nixpkgs.nixlore.dev>
References: <210042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210042#issuecomment-1377488330
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should use `--` to mark the end of options to `printf`, otherwise dashes will be interpreted as options, which amounts to roughly the same problem as before.
