From: "MaxHearnden" <MaxHearnden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: prismlauncher
Date: Tue, 02 May 2023 17:20:05 +0000
Message-ID: <229358.c1531856794@nixpkgs.nixlore.dev>
In-Reply-To: <229358@nixpkgs.nixlore.dev>
References: <229358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229358#issuecomment-1531856794
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have done a bisection and it appears that the first bad commit was https://github.com/nixos/nixpkgs/commit/9a0754061262b3bd5bdc56ddb5dd971f9245b112
