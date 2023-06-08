From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browserpass: fix dynamic loader
Date: Thu, 08 Jun 2023 22:17:12 +0000
Message-ID: <236258.c1583461473@nixpkgs.nixlore.dev>
In-Reply-To: <236258@nixpkgs.nixlore.dev>
References: <236258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236258#issuecomment-1583461473
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ncfavier greetings

thank you for raising this issue. I am a bit confused though, following https://hydra.nixos.org/job/nixpkgs/trunk/browserpass.x86_64-darwin I cant see any errors. 

I also don't understand why autoPatchelfHook would break eval, does it `throw` error ?
