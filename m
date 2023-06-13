From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unityhub on unstable(3.4.2) can't open Unity Editor 2019.4.39f1
Date: Tue, 13 Jun 2023 20:47:01 +0000
Message-ID: <236381.c1590004379@nixpkgs.nixlore.dev>
In-Reply-To: <236381@nixpkgs.nixlore.dev>
References: <236381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236381#issuecomment-1590004379
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm just tested myself and adding `openssl_1_1` to `extraLibs` did *seem* to make the libssl error go away in one of my 2021.3.16f1 projects. Is there some reason that this wouldn't be consistent across systems?

I'm not sure if we should even support Unity 2019, since it is end of life on Unity's side, I believe.
