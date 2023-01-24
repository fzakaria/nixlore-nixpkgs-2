From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.marco: 1.26.0 -> 1.26.1
Date: Tue, 24 Jan 2023 20:22:47 +0000
Message-ID: <212431.c1402585912@nixpkgs.nixlore.dev>
In-Reply-To: <212431@nixpkgs.nixlore.dev>
References: <212431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212431#issuecomment-1402585912
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds, tests fine, even added this to double-check since I don't use enough of MATE on my own system to run it:
```
      with subtest("Make sure marco is running [TMP]"):
          machine.succeed("ps aux | grep marco")
```
