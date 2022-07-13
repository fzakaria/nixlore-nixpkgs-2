From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] go,goBuildModules: bump default go version to 1.18
Date: Wed, 13 Jul 2022 15:57:28 +0000
Message-ID: <179622.c1183400387@nixpkgs.nixlore.dev>
In-Reply-To: <179622@nixpkgs.nixlore.dev>
References: <179622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179622#issuecomment-1183400387
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Trivy is one of them and the breakage is causing me problems at work

If it's not removed in this PR I'll make a PR straight after (excluding when I'm sleeping) :slightly_smiling_face: 

---

Edit: in fact reading through this thread I might be able to drop it now because of #176661

---

Edit2: Just dropped it but still have the issue branched off a fresh master

![mac](https://user-images.githubusercontent.com/9866621/178809597-d40e1f54-5ed6-494e-b6e6-6391171f2faa.png)


cc: @chasecaleb

---

Edit3: It will work after this PR is merged though, [`dc59484` (#179622)](https://github.com/NixOS/nixpkgs/pull/179622/commits/dc59484924ac2e2e1ec987f951b32366ee900805) is the important commit
