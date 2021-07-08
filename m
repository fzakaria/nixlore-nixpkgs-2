From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powershell: Add keyutils
Date: Thu, 08 Jul 2021 11:21:19 +0000
Message-ID: <129631.c876355926@nixpkgs.nixlore.dev>
In-Reply-To: <129631@nixpkgs.nixlore.dev>
References: <129631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129631#issuecomment-876355926
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It saves the login now, the problem is that the tokens it uses are very large and it was hitting the user keyring size quota. I fixed it by doing ```sudo sysctl kernel.keys.maxbytes=100000```
