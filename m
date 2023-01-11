From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuifimanager: init at 2.3.4
Date: Wed, 11 Jan 2023 01:58:43 +0000
Message-ID: <208023.c1378145157@nixpkgs.nixlore.dev>
In-Reply-To: <208023@nixpkgs.nixlore.dev>
References: <208023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208023#issuecomment-1378145157
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated both packages to the newest version. TUIFIManager added a new dependency, send2trash, which I can't get it to build with. It is already packages and I added it to propagatedBuildInputs, but it's failing to build with this error:
```
> ERROR: Could not find a version that satisfies the requirement Send2Trash==1.8.0 (from tuifimanager) (from versions: none)
> ERROR: No matching distribution found for Send2Trash==1.8.0
```
