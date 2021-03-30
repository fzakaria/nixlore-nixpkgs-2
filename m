From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcbuild: fix missing library for PlistBuddy
Date: Tue, 30 Mar 2021 09:00:04 +0000
Message-ID: <117967.c810047798@nixpkgs.nixlore.dev>
In-Reply-To: <117967@nixpkgs.nixlore.dev>
References: <117967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117967#issuecomment-810047798
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The actions bot is failing with this:
```
 ! [remote rejected]         patch-xcbuild -> patch-xcbuild (refusing to allow a GitHub App to create or update workflow `.github/workflows/editorconfig.yml` without `workflows` permission)
error: failed to push some refs to 'https://github.com/mroi/nixpkgs.git'
Error: Process completed with exit code 1.
```
I am unfamiliar with GitHub actions, so I am not sure how to fix that to cause the bot to succeed. Should I just retarget this PR manually?
