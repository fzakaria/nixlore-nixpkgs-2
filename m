From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium build fails, No space left on device
Date: Tue, 13 Oct 2020 17:51:54 +0000
Message-ID: <100281.c707908556@nixpkgs.nixlore.dev>
In-Reply-To: <100281@nixpkgs.nixlore.dev>
References: <100281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100281#issuecomment-707908556
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Maybe you're out of inodes instead of space?

yes, that is the issue here

![Screenshot from 2020-10-13 19-50-08](https://user-images.githubusercontent.com/91113/95897216-75a17f00-0d8d-11eb-9508-fab0d9d0e7d8.png)

even unpacking the source requires more than 409600 inodes
