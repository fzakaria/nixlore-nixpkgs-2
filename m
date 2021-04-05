From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srb2: init at 2.2.8
Date: Mon, 05 Apr 2021 22:27:25 +0000
Message-ID: <105087.c813686100@nixpkgs.nixlore.dev>
In-Reply-To: <105087@nixpkgs.nixlore.dev>
References: <105087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105087#issuecomment-813686100
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @rmcgibbo hmm I can't replicate that at all?
> 
> ```
> I_Error(): srb2.pk3 not found! Expected in /home/mcgibbon/.cache/nixpkgs-review/pr-105087, ss file: /home/mcgibbon/.cache/nixpkgs-review/pr-105087/srb2.pk3
> ```
> 
> seems weird to me especially since this file just gets downloaded and then unzipped with 7zip? not sure what could go wrong there?

It looks for the file at the wrong directories, to be exact not in the nix store. This needs to be patched.
