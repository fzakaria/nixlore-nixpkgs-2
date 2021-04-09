From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 1.6.12 -> 2.0.10
Date: Fri, 09 Apr 2021 11:33:18 +0000
Message-ID: <110863.c816619297@nixpkgs.nixlore.dev>
In-Reply-To: <110863@nixpkgs.nixlore.dev>
References: <110863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110863#issuecomment-816619297
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![image](https://user-images.githubusercontent.com/131599/114173833-108fa600-9938-11eb-943f-070eed3f7bb1.png)

So one problem was that `checkPasswords` was not set, so the password file was not included.
