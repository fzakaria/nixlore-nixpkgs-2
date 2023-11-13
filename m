From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Transmission service fails to start inside a container
Date: Mon, 13 Nov 2023 15:14:47 +0000
Message-ID: <258793.c1808355485@nixpkgs.nixlore.dev>
In-Reply-To: <258793@nixpkgs.nixlore.dev>
References: <258793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258793#issuecomment-1808355485
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ju1m I've stumbled upon this issue as well, and wondering if there is anything we can do about it regarding the Transmission service. I had to disable the following is well, before it played nicely in my setup.

```
          PrivateMounts = lib.mkForce false;
          PrivateUsers = lib.mkForce false;
```
