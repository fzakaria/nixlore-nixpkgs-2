From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etcd: add package option
Date: Thu, 24 Nov 2022 02:04:50 +0000
Message-ID: <202611.c1325854021@nixpkgs.nixlore.dev>
In-Reply-To: <202611@nixpkgs.nixlore.dev>
References: <202611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202611#issuecomment-1325854021
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3.4 has a bunch of breaking changes which is why the default is still 3.3. 

Likely that the module won't work with any version except 3.3 without additional changes so there isn't any benefit in adding a package option.
