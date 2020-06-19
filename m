From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] json-c: 0.13.1 -> 0.14
Date: Fri, 19 Jun 2020 13:57:56 +0000
Message-ID: <90883.c646651370@nixpkgs.nixlore.dev>
In-Reply-To: <90883@nixpkgs.nixlore.dev>
References: <90883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90883#issuecomment-646651370
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only cryptsetup remains on 0.13.1 now. Unfortunately the upstream commits do not apply cleanly to our version. Looking at the [difficulties Fedora had](https://bugzilla.redhat.com/show_bug.cgi?id=1824878) I'd suggest waiting for cryptsetup update to 2.3.3 (#91017) which is compatible with json-c-0.14.
