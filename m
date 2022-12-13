From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linx-server: init at unstable-2021-12-24
Date: Tue, 13 Dec 2022 11:26:46 +0000
Message-ID: <202978.c1348279166@nixpkgs.nixlore.dev>
In-Reply-To: <202978@nixpkgs.nixlore.dev>
References: <202978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202978#issuecomment-1348279166
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ofborg is failing to build this packages and you posted it three times in the thread. Before posting it again please fix the build.

maybe I am looking at a different dashboard than you, but I see 17 successful checks and 4 neutral checks. can you point me to where you are seeing "ofborg is failing to build this packages"?

also, I am sorry for repeatedly posting this change in discourse, but I waited the requested week between each post. please let me know if I should be using that thread differently, but I was posting it there to get review feedback. 

> Disabling all tests is not great and if you don't know how to fix it we should skip this one.

as I indicated before, this appears to legitimately be a broken upstream test.

EDIT: I have patched out the broken test and submitted the fix upstream. let me know if this is not sufficient.
