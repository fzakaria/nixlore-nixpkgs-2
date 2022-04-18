From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uasm: 2.53 -> 2.55; _7zz: build with useUasm in more platforms
Date: Mon, 18 Apr 2022 17:56:27 +0000
Message-ID: <169219.c1101608877@nixpkgs.nixlore.dev>
In-Reply-To: <169219@nixpkgs.nixlore.dev>
References: <169219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169219#issuecomment-1101608877
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building for aarch64-linux (raspberry pi 4), 7zz built with `-mtune=cortex-a53`.

![image](https://user-images.githubusercontent.com/5861043/163851731-9481fea5-3938-4ea4-b672-22e471a82923.png)

![image](https://user-images.githubusercontent.com/5861043/163851697-285bd31e-a3c7-4693-a8d4-01de7a834ab2.png)
