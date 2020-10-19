From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix #98209. Test all agda packages
Date: Mon, 19 Oct 2020 09:27:09 +0000
Message-ID: <98214.c711906334@nixpkgs.nixlore.dev>
In-Reply-To: <98214@nixpkgs.nixlore.dev>
References: <98214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98214#issuecomment-711906334
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have ofBorg rights, that is not the problem. The problem is that as I understand it you want:
PR put in for standard library -> ofBorg tests all downstream packages.

The test you have added does not do this. It adds checking all agda packages to the agda test, which can only be run manually.
