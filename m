From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.debugpy: add aarch64-linux compile flags
Date: Tue, 30 Nov 2021 23:25:47 +0000
Message-ID: <148069.r819658843@nixpkgs.nixlore.dev>
In-Reply-To: <148069@nixpkgs.nixlore.dev>
References: <148069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148069#pullrequestreview-819658843
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

:heart: Thanks! ARM systems aren't supported by default, but it should still work with this heuristic: https://github.com/microsoft/debugpy/blob/v1.5.1/src/debugpy/_vendored/pydevd/pydevd_attach_to_process/add_code_to_python_process.py#L186-L195 
(Like it does on aarch64-darwin).

Reviewed-by: kira-bruneau <kira-bruneau@users.noreply.github.com>
