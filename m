From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rescue.target is broken
Date: Mon, 18 Oct 2021 22:27:37 +0000
Message-ID: <142136.c946217882@nixpkgs.nixlore.dev>
In-Reply-To: <142136@nixpkgs.nixlore.dev>
References: <142136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142136#issuecomment-946217882
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce
![PXL_20211018_222403856 MP](https://user-images.githubusercontent.com/30902201/137814934-af87a3b1-1894-4335-bc2a-75dc8a4bd2a9.jpg)

Can you try to run `journalctl -u rescue.service` for more logs?
