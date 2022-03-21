From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: add warning to actions with writeable GITHUB_TOKEN
Date: Mon, 21 Mar 2022 07:53:41 +0000
Message-ID: <164880.c1073568122@nixpkgs.nixlore.dev>
In-Reply-To: <164880@nixpkgs.nixlore.dev>
References: <164880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164880#issuecomment-1073568122
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- .github/workflows/basic-eval.yml: does not use pull_request_target
- .github/workflows/no-channel.yml: same
- .github/workflows/labels.yml: Not sure about this one, it allows writing to the current pull-request but not content? Maybe I add a warning just in case.
