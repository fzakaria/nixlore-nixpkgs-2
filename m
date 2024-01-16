From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sourcery: init at 1.15.0
Date: Tue, 16 Jan 2024 21:44:13 +0000
Message-ID: <244908.c1894563423@nixpkgs.nixlore.dev>
In-Reply-To: <244908@nixpkgs.nixlore.dev>
References: <244908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244908#issuecomment-1894563423
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it's been a while since I took a better look at this PR.
I rebased to a more recent commit.
I updated the version to `1.15.0`
I moved the package to `pkgs/by-name` while using `buildPythonApplication` instead of treating this as a normal python package (because it is not).
I also combined the two commits into one.
