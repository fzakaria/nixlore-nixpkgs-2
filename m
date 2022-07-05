From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k9s: 0.25.18 -> 0.25.21
Date: Tue, 05 Jul 2022 18:30:40 +0000
Message-ID: <179404.c1175366221@nixpkgs.nixlore.dev>
In-Reply-To: <179404@nixpkgs.nixlore.dev>
References: <179404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179404#issuecomment-1175366221
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada looking in tests logs for darwin and arm64, seems that preCheck is needed for the version check.

https://github.com/NixOS/nixpkgs/pull/179404/checks?check_run_id=7201901219
https://github.com/NixOS/nixpkgs/pull/179404/checks?check_run_id=7201899898

EDIT: I am adding it back.
