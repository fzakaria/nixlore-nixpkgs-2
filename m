From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: remove isMachO helper function
Date: Thu, 16 Sep 2021 23:02:56 +0000
Message-ID: <138186.c921319919@nixpkgs.nixlore.dev>
In-Reply-To: <138186@nixpkgs.nixlore.dev>
References: <138186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138186#issuecomment-921319919
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In that case, then I'm not sure how we'd go about writing a test for this, sadly.

You could write a VM test that copies the `nixpkgs` src into the VM and then uses an absolute path input there? 

Unfortunately complicated :(
