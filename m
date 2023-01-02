From: "hadilq" <hadilq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: Implement cmdline-tools and patcher
Date: Mon, 02 Jan 2023 19:45:09 +0000
Message-ID: <208793.c1369169021@nixpkgs.nixlore.dev>
In-Reply-To: <208793@nixpkgs.nixlore.dev>
References: <208793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208793#issuecomment-1369169021
X-GitHub-Login: hadilq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @numinit , please review this one. Thanks. 

- I decided to merge this one first, then 394e8e0f619d7a3648835b8c52d2f2b46d329066 to show the complains of the `avdmanager` about `package.xml` files.
- Also `avdmanager` cannot create avd, but next PR will fix it.

In the end, I want to add some tests to run commands in the shell of `example/shell.nix`. I took a look on tests in `nixos/tests`, but couldn't find any of them that opens an example shell and run commands there! Could you guide me through the best choices to make the tests here?
