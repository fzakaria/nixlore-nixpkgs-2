From: "siph" <siph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/sshd: print the offending keys when we detect duplicate sshd config keys.
Date: Tue, 30 May 2023 18:02:39 +0000
Message-ID: <234755.r1451527992@nixpkgs.nixlore.dev>
In-Reply-To: <234755@nixpkgs.nixlore.dev>
References: <234755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234755#pullrequestreview-1451527992
X-GitHub-Login: siph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested this with `passwordAuthentication` and `permitRootLogin` and it works fine.

```shell
error:
       Failed assertions:
       - Duplicate sshd config key; does your capitalization match the option's? Duplicate keys: (PasswordAuthentication, passwordAuthentication), (PermitRootLogin, permitRootLogin)

```

Reviewed-by: siph <siph@users.noreply.github.com>
