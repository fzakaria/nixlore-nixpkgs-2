From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtbase depends on gdb via valgrind
Date: Fri, 30 Dec 2022 14:18:11 +0000
Message-ID: <208246.c1367943386@nixpkgs.nixlore.dev>
In-Reply-To: <208246@nixpkgs.nixlore.dev>
References: <208246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208246#issuecomment-1367943386
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should have been a build time dependency for qtbase. And as it is only referenced in dev output, it should normally not be referenced in system closures, except for issues like https://github.com/NixOS/nixpkgs/pull/192778
 
Edit, quazip wasn't fixed by that, https://github.com/NixOS/nixpkgs/pull/192778#issuecomment-1257003631. let me look into it tomorrow.
