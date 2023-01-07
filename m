From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] process-compose: 0.29.1 -> 0.29.7
Date: Sat, 07 Jan 2023 15:54:45 +0000
Message-ID: <209287.c1374523673@nixpkgs.nixlore.dev>
In-Reply-To: <209287@nixpkgs.nixlore.dev>
References: <209287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209287#issuecomment-1374523673
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAICT There is no good way of using fetchFromGitHub and get the proper commit/commit date data.

For now maybe try `leaveDotGit = true;`, see [some of the examples](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20date%20-u%20-d%20%22%40%24(git%20log%20-1%20--pretty%3D%25ct)%22%20%22%2B%27%25Y-%25m-%25dT%25H%3A%25M%3A%25SZ%27%22%20%3E%20%24out%2FSOURCE_DATE_EPOCH&type=code).
