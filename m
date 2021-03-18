From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbfd: Patch CVE-2020-35448
Date: Thu, 18 Mar 2021 18:17:48 +0000
Message-ID: <116757.c802179616@nixpkgs.nixlore.dev>
In-Reply-To: <116757@nixpkgs.nixlore.dev>
References: <116757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116757#issuecomment-802179616
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't comment on it because its too far away from the edits, but see the `patches = binutils-unwrapped.patches ++ [` line; binutils patches are automatically reused by libbfd.
