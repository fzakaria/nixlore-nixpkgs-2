From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos test driver: Test are failing when busybox is installed
Date: Tue, 11 Jul 2023 13:53:00 +0000
Message-ID: <241938.c1630877010@nixpkgs.nixlore.dev>
In-Reply-To: <241938@nixpkgs.nixlore.dev>
References: <241938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241938#issuecomment-1630877010
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it's inside the VM the problem appears, shouldn't we use abspath to the correct base64 instead of hoping the one in PATH is compatible?
