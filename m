From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services. nginx.enableSandbox still exists
Date: Thu, 10 Sep 2020 00:08:12 +0000
Message-ID: <97611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97611
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ping @Izorkin @Mic92 @Ma27 @flokli 

It was agreed that `services.nginx.enableSandbox` should be removed before `20.09`. It was generally accepted that an `enableSandbox` option isn't a great idea and was added to the module temporarily for ease of testing. It is important to remove this because other people have seen this option and started believing this is an accepted design pattern for NixOS modules - we don't want people getting the wrong idea and having more options like this slip in.

@Izorkin can you please file a PR removing this option and the entry from the `20.09` release notes?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97611
