From: "sengaya" <sengaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.ansible-lint: 5.0.2 -> 5.0.8
Date: Thu, 13 May 2021 22:28:07 +0000
Message-ID: <122442.c840871223@nixpkgs.nixlore.dev>
In-Reply-To: <122442@nixpkgs.nixlore.dev>
References: <122442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122442#issuecomment-840871223
X-GitHub-Login: sengaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt Thanks again for the feedback. I noticed one thing since a couple of versions and wonder if you might have an idea (sorry, a bit off-topic now):
During the build it says:
```
Created wheel for ansible-lint: filename=ansible_lint-0.0.0-py3-none-any.whl
```
which somehow results in
```
$ ansible-lint --version
ansible-lint 0.0.0 using ansible 2.9.12
```
Not really a big deal but somehow annoying. I tried to dig into it a bit but I did not understand where the `0.0.0` is coming from, especially as in other places the correct `5.0.8` is used.
