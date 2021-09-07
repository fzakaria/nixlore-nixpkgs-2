From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cocoapods broken due to wrong platform
Date: Tue, 07 Sep 2021 10:28:07 +0000
Message-ID: <136971.c914188105@nixpkgs.nixlore.dev>
In-Reply-To: <136971@nixpkgs.nixlore.dev>
References: <136971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136971#issuecomment-914188105
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess on option is to modify this line:
https://github.com/NixOS/nixpkgs/blob/23d5823337f4502dfa17e192d8c53a47cabcb6b4/pkgs/development/mobile/cocoapods/update#L9
To look like this:
```sh
bundler lock --add-platform x86_64-darwin-17
```
