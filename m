From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-20.09 got force push?
Date: Sat, 16 Jan 2021 15:47:49 +0000
Message-ID: <109384.c761585009@nixpkgs.nixlore.dev>
In-Reply-To: <109384@nixpkgs.nixlore.dev>
References: <109384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109384#issuecomment-761585009
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One way to work around that issue would be to add a "never-pass" CI check, that never succeeds. And then add it to the branch protection:
![image](https://user-images.githubusercontent.com/3248/104816291-234f7e80-5812-11eb-9567-3cb3886c6b98.png)
