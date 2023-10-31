From: "augustebaum" <augustebaum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problems running pip for python 3.10
Date: Tue, 31 Oct 2023 11:07:03 +0000
Message-ID: <222093.c1786997682@nixpkgs.nixlore.dev>
In-Reply-To: <222093@nixpkgs.nixlore.dev>
References: <222093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222093#issuecomment-1786997682
X-GitHub-Login: augustebaum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://github.com/NixOS/nixpkgs/issues/198059 this might be solved by using a newer version of `pip`, which can be achieved by using a more up-to-date version of nixpkgs:
```ini
# In .replit
run = "python askit.py"

[nix]
channel = "stable-23_05"
```
