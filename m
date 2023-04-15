From: "tehmatt" <tehmatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] functiontrace: add functiontrace-server dependency
Date: Sat, 15 Apr 2023 04:35:08 +0000
Message-ID: <224570.c1509499216@nixpkgs.nixlore.dev>
In-Reply-To: <224570@nixpkgs.nixlore.dev>
References: <224570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224570#issuecomment-1509499216
X-GitHub-Login: tehmatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Functiontrace isn't really a python package, but is instead a version-agnostic tool that works with Python programs, so a top-level `functiontrace` makes more sense than `python3XPackages.functiontrace`.
