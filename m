From: "hugolgst" <hugolgst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/luksroot: add renewKey option
Date: Wed, 20 Oct 2021 08:51:11 +0000
Message-ID: <107038.c947460982@nixpkgs.nixlore.dev>
In-Reply-To: <107038@nixpkgs.nixlore.dev>
References: <107038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107038#issuecomment-947460982
X-GitHub-Login: hugolgst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will rebase. 
The code for the renewal is the same as it was already. The change consists in adding a parameter to choose if you want the renewal to be effective or not.
You can try to input wrong passwords three times to see if the header is renewed or not.
