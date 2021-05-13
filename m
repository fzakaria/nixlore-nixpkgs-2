From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fancy-motd: init at unstable-2021-05-15
Date: Thu, 13 May 2021 23:22:32 +0000
Message-ID: <122885.c840890502@nixpkgs.nixlore.dev>
In-Reply-To: <122885@nixpkgs.nixlore.dev>
References: <122885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122885#issuecomment-840890502
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While this builds, when I try to run this i always get this error, regardless of if it's installed inside with my user profile or inside the nix-review shell:
> 
> ```
> $ motd
> /nix/store/02c63zqrbzqbrxk4nr2qy4zxki6i30gm-fancy-motd-20211305/lib/framework.sh: line 2: /nix/store/02c63zqrbzqbrxk4nr2qy4zxki6i30gm-fancy-motd-20211305/lib/config.sh: No such file or directory
> ```

I've made some upstream changes today and forgot to include the `config.sh`. It should work now if you run `motd`.
