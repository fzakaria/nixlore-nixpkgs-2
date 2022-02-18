From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq: allow static linking by moving wrapGAppsHook to nativeBuildInputs
Date: Fri, 18 Feb 2022 12:57:07 +0000
Message-ID: <160617.c1044486695@nixpkgs.nixlore.dev>
In-Reply-To: <160617@nixpkgs.nixlore.dev>
References: <160617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160617#issuecomment-1044486695
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since ligo depends on coq I had to build it in the static closure which failed with `error: attribute 'runtimeShell' missing` while evaluating. This change fixes it.
