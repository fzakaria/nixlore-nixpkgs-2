From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission: download directory creation on zfs filesystems prevents zfs from mounting
Date: Sat, 10 Oct 2020 01:20:14 +0000
Message-ID: <100074.c706462289@nixpkgs.nixlore.dev>
In-Reply-To: <100074@nixpkgs.nixlore.dev>
References: <100074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100074#issuecomment-706462289
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ju1m what if we only provision the state directory (`home`) if left as the default value. If the user specifies a custom value we rely on the sysadmin to provision the directory ahead of time with the appropriate permissions, etc...

A **very** rough sketch of what that might look like [here](https://github.com/NixOS/nixpkgs/commit/13a97d41a144fb1033cf883ecb39edc34dac86f6).
