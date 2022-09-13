From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GnuPG regression with YubiKey
Date: Tue, 13 Sep 2022 07:34:03 +0000
Message-ID: <188228.c1245015956@nixpkgs.nixlore.dev>
In-Reply-To: <188228@nixpkgs.nixlore.dev>
References: <188228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188228#issuecomment-1245015956
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, unfortunately there has been no new release since the fix:
![Screenshot from 2022-09-13 09-30-28](https://user-images.githubusercontent.com/280235/189838682-641d3e34-ea8a-4996-956e-e3c1c2747173.png)

So in the meantime I guess the best fix would be to add the patch to the nixpkgs gnupg package. Anyone could create a PR adding the patch to nixpkgs, I think that would be a justified patch to include. I haven't personally gotten around to it yet.
