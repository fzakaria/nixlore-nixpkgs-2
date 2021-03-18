From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.lxml: fix build on darwin
Date: Thu, 18 Mar 2021 00:44:07 +0000
Message-ID: <116669.c801533061@nixpkgs.nixlore.dev>
In-Reply-To: <116669@nixpkgs.nixlore.dev>
References: <116669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116669#issuecomment-801533061
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 your command seems to rebase onto `master`:
```
$ git rebase --onto=origin/staging --onto=origin/staging-next --onto=origin/master HEAD~1
Current branch ivan/lxml-darwin is up to date.
```
```
$ git log -2
commit fd04a5e15401f1ae17791c5e0ac66cc423f0f70f (HEAD -> ivan/lxml-darwin)
Author: Ivan Babrou <github@ivan.computer>
Date:   Wed Mar 17 13:32:48 2021 -0700

    pythonPackages.lxml: fix build on darwin

commit ea68396a78b6143fc97c8319ba29c408a80faf9f (origin/master, origin/HEAD)
Merge: 3643876a3c1 59617f748e5
Author: Sandro <sandro.jaeckel@gmail.com>
Date:   Thu Mar 18 01:41:03 2021 +0100

    Merge pull request #101510 from omasanori/libressl-3.2.2

    libressl_3_2: init at 3.2.5, libressl_3_1: 3.1.4 -> 3.1.5
```
It may be easier to ask the bot to do the right thing.
