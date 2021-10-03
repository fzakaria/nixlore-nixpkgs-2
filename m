From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thoughts on how to improve Linux kernel maintenance a bit
Date: Sun, 03 Oct 2021 13:01:57 +0000
Message-ID: <140281.c932946883@nixpkgs.nixlore.dev>
In-Reply-To: <140281@nixpkgs.nixlore.dev>
References: <140281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140281#issuecomment-932946883
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we are using the hardened kernels on our infrastructure, I'm a big fan of changing the way it currently works. I don't know how many people other than us use the hardened kernels, but I don't think it's fesible for everybody to overlay in the hardened kernel **and** keep it up to date, especially for new users who are switching from other Distros and want to keep their kernels. For this reason, I tend to prefer your second idea.

I did this for OpenSSH in #115012 as well and I think most of the user base who are using the stock ssh benefit from this change with the others having to accept the less maintained packages.
