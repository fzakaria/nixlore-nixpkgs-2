From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] common-updater-scripts: fixes
Date: Sat, 02 Oct 2021 03:03:20 +0000
Message-ID: <139913.c932670816@nixpkgs.nixlore.dev>
In-Reply-To: <139913@nixpkgs.nixlore.dev>
References: <139913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139913#issuecomment-932670816
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be nicer to check the return status of `nix hash` command – feature detection is easier to comprehend than version checks and less can go wrong.
