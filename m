From: "crazazy" <crazazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: REQUEST: Add the Taichi Python package
Date: Thu, 04 Nov 2021 11:32:00 +0000
Message-ID: <143181.c960684830@nixpkgs.nixlore.dev>
In-Reply-To: <143181@nixpkgs.nixlore.dev>
References: <143181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143181#issuecomment-960684830
X-GitHub-Login: crazazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh hey! sorry for the late response
It seems like they have a [shell script in .github/workflows](https://github.com/taichi-dev/taichi/blob/master/.github/workflows/scripts/unix_test.sh) that sort of automates the tests. Don't know for sure if it goes through the tests folder though
**Edit:**
It seems like it builds the tests into itself and then allows you to test it with the "ti test" subcommand
