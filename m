From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_testing_bcachefs: 5.13-2021-07-08 -> 5.13.2021-09-22
Date: Thu, 23 Sep 2021 14:19:04 +0000
Message-ID: <138986.c925860283@nixpkgs.nixlore.dev>
In-Reply-To: <138986@nixpkgs.nixlore.dev>
References: <138986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138986#issuecomment-925860283
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I thought they are expected as separate PR's in general, no?

since they are related and should be updated together, it's ok to have them in one PR, even one commit

so when someone checks out that commit, it works

>bcachefs-tools build fails and I'd need to investigate how to fix that.

maybe choose another commit if the problem is upstream
