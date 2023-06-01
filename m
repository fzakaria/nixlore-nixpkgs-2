From: "hoidOS" <hoidOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: error: value is null while a Boolean was expected
Date: Thu, 01 Jun 2023 08:48:47 +0000
Message-ID: <234948.c1571621632@nixpkgs.nixlore.dev>
In-Reply-To: <234948@nixpkgs.nixlore.dev>
References: <234948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234948#issuecomment-1571621632
X-GitHub-Login: hoidOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > FYI, `toString null == ""`. [4431bab](https://github.com/NixOS/nixpkgs/commit/4431bab00361e3652201f1ae98d79913a36e3bc5) seems to be the fix to the error introduced in [4b94ae4](https://github.com/NixOS/nixpkgs/commit/4b94ae4bc62e7fb2b05da58ca997fd6c3c218a85).
> 
> Hello I'm new to nixos can anyone tell or show guide how to fix this issue.

The issue is fixed and you need to update your channels.
