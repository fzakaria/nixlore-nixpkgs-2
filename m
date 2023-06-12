From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] diffutils: 3.9 -> 3.10
Date: Mon, 12 Jun 2023 12:36:29 +0000
Message-ID: <233306.c1587258244@nixpkgs.nixlore.dev>
In-Reply-To: <233306@nixpkgs.nixlore.dev>
References: <233306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233306#issuecomment-1587258244
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diffutils 3.10 appears to hang on Rosetta 2 during the `test-c-stack` test like gnugrep 3.11 does. I expect this is going to be an issue with anything using gnulib and the `test-c-stack` test under Rosetta 2.
