From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AppImages can't get past `tauri-utils`' check
Date: Wed, 24 May 2023 01:30:19 +0000
Message-ID: <200955.c1560335053@nixpkgs.nixlore.dev>
In-Reply-To: <200955@nixpkgs.nixlore.dev>
References: <200955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200955#issuecomment-1560335053
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A process can modify its own /proc/self/exe using `PR_SET_MM_EXE_FILE`. I'm not aware of a way for a process to cleanly modify *another* process's /proc/self/exe, but LD_PRELOAD could possibly be used?
