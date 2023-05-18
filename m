From: "headblockhead" <headblockhead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unityhub: update dependency openssl_1_1 -> openssl_3
Date: Thu, 18 May 2023 18:33:21 +0000
Message-ID: <231547.c1553466445@nixpkgs.nixlore.dev>
In-Reply-To: <231547@nixpkgs.nixlore.dev>
References: <231547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231547#issuecomment-1553466445
X-GitHub-Login: headblockhead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello! Just commenting to say that after this commit, When starting up an older version of Unity (such as Unity 2021.2.17f1) I get 'no usable version of libssl was found'. Downgrading the unity-hub package to nixpkgs afb1ed8 works perfectly.

No action is required - just mentioning for the record.
