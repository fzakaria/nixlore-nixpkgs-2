From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Patch python-gnupg to fix tests on aarch64
Date: Wed, 23 Dec 2020 02:35:25 +0000
Message-ID: <107418.r557475260@nixpkgs.nixlore.dev>
In-Reply-To: <107418@nixpkgs.nixlore.dev>
References: <107418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107418#pullrequestreview-557475260
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, please add a comment next to the version stating:
```
  version = "0.4.6"; # please remove ./fix_permission_denied_test.patch >0.4.6
```
