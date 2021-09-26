From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add shopt inherit_errexit
Date: Sun, 26 Sep 2021 07:44:24 +0000
Message-ID: <139508.c927251898@nixpkgs.nixlore.dev>
In-Reply-To: <139508@nixpkgs.nixlore.dev>
References: <139508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139508#issuecomment-927251898
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is `nullglob` really a good default for us? I would imagine it might lead to real problems being ignored at build time. Why not `failglob` instead?
