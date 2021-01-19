From: "seb314" <seb314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jamulus: 3.6.1 -> 3.6.2
Date: Tue, 19 Jan 2021 16:33:52 +0000
Message-ID: <109967.c762962421@nixpkgs.nixlore.dev>
In-Reply-To: <109967@nixpkgs.nixlore.dev>
References: <109967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109967#issuecomment-762962421
X-GitHub-Login: seb314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update looks good!

Details, maybe unrelated here:
works on my NixOS with jack2Full & qjackctl from a recent-ish nixpkgs (9e2880e5fa0cda607ad670cde12dc93735d2f97a)
however, neither 3.6.0, 3.6.1, or 3.6.2 of jamulus can be started with jack2Full & qjackctl from the default version I get with NixOS 20.03. In that case I get
```
➜  ~ jamulus
JackLinuxFutex::Signal name =  already deallocated!!
ResumeRefNum error
jamulus: ../common/JackGraphManager.cpp:48: void Jack::JackGraphManager::AssertPort(jack_port_id_t): Assertion `port_index < fPortMax' failed.
[1]    26458 abort (core dumped)  jamulus
```
