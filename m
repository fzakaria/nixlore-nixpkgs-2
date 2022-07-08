From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] go,goBuildModules: bump default go version to 1.18
Date: Fri, 08 Jul 2022 10:23:25 +0000
Message-ID: <179622.c1178820771@nixpkgs.nixlore.dev>
In-Reply-To: <179622@nixpkgs.nixlore.dev>
References: <179622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179622#issuecomment-1178820771
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't see this PR and already started to script the task :/ The script is currently running and is generating new vendor hashes when needed.
While I believe my approach with scripting this task is more future-proof in the long run, I actually prefer this PR because it fixes additional things as well.
~~Once the script is finished, I will open a (draft) PR as well so you can check if you missed any hashes.~~ I'm still investigating if I can automatically mark packages as broken on Darwin but I will keep you posted.
