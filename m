From: "afontaine" <afontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] plasma5: 5.20 -> 5.21
Date: Thu, 25 Feb 2021 16:14:43 +0000
Message-ID: <110536.c786019863@nixpkgs.nixlore.dev>
In-Reply-To: <110536@nixpkgs.nixlore.dev>
References: <110536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110536#issuecomment-786019863
X-GitHub-Login: afontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My attempts to run `nix-review` on this PR have failed, all with errors roughly following the below:

```
error: --- Error ------------------------------------------------------------------------------------------------------------- nix
builder for '/nix/store/54qs81vr7q2nq18k8asv23yp1m279gr8-env.drv' failed with exit code 1; last 3 log lines:
  Error: detected mismatched Qt dependencies:
      /nix/store/jx9niyr7kv0yplsvc8iq43wbqnpcjnqw-qtbase-5.14.2-dev
      /nix/store/gwpcrjjrw7kk82hin81jhf7xv97qqh4m-qtbase-5.12.10-dev
```

Is there anything additional required here that I am missing?
