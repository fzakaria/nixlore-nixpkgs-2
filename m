From: "loco-choco" <loco-choco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unityhub on unstable(3.4.2) can't open Unity Editor 2019.4.39f1
Date: Tue, 13 Jun 2023 19:09:26 +0000
Message-ID: <236381.c1589876276@nixpkgs.nixlore.dev>
In-Reply-To: <236381@nixpkgs.nixlore.dev>
References: <236381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236381#issuecomment-1589876276
X-GitHub-Login: loco-choco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 It opens newer versions of Unity, but they have the same issue as https://github.com/NixOS/nixpkgs/issues/205019. Overriding extraPkgs to use  openssl_1_1 sadly didn't help, maybe it is because there is already openssl in there, and it is trying to first load it instead of openssl_1_1?
