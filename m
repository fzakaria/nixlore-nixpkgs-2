From: "farcaller" <farcaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gimme-aws-creds: init at 2.5.0
Date: Thu, 05 Jan 2023 17:44:48 +0000
Message-ID: <206598.r1237790791@nixpkgs.nixlore.dev>
In-Reply-To: <206598@nixpkgs.nixlore.dev>
References: <206598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206598#pullrequestreview-1237790791
X-GitHub-Login: farcaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Doesn't seem to start up:
```
$ gimme-aws-creds --action-configure
Traceback (most recent call last):
  File "/nix/store/nf3xpskn8xk2r3ang3zfa9nk0q04b25w-gimme-aws-creds-2.4.4/bin/.gimme-aws-creds-wrapped", line 14, in <module>
    from gimme_aws_creds.main import GimmeAWSCreds
  File "/nix/store/nf3xpskn8xk2r3ang3zfa9nk0q04b25w-gimme-aws-creds-2.4.4/lib/python3.10/site-packages/gimme_aws_creds/main.py", line 24, in <module>
    from okta.framework.ApiClient import ApiClient
ModuleNotFoundError: No module named 'okta.framework'
```
