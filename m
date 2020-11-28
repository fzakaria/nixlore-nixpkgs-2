From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] EXPERIMENTAL: replace bash with oil
Date: Sat, 28 Nov 2020 15:22:43 +0000
Message-ID: <105233.c735244015@nixpkgs.nixlore.dev>
In-Reply-To: <105233@nixpkgs.nixlore.dev>
References: <105233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105233#issuecomment-735244015
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A bash` works.

```
$ nix path-info -Sshr .#bash
/nix/store/1b3308hdqqxzpjmn0d21d43ixwqv1iry-bash-oil           	760.0 	 39.2M
/nix/store/3g1qm2xf7ysfdnka7hb1mwgx8i4fgxl0-glibc-2.32         	 29.7M	 31.4M
/nix/store/a076ip3brcj4x5a1rnj2j5qisfqh9xgk-oil-0.8.4          	  4.1M	 39.2M
/nix/store/g4gk96z9i98hyyf2j4mzn8vvws6gb7i3-libidn2-2.3.0      	217.5K	  1.8M
/nix/store/ma8xwfjik16p74wxdj640d7mk8wj58z9-libunistring-0.9.10	  1.6M	  1.6M
/nix/store/ydziqgw4hb71mzwgigm641m1wm1isfa5-readline-6.3p08    	382.7K	 35.2M
/nix/store/zg0npll5jbm6fbq6pahva3bhj1krmds3-ncurses-6.2        	  3.4M	 34.8M
```
