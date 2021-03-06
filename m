From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: adapt eclib test expected output, revert cypari2 update
Date: Sat, 06 Mar 2021 15:31:25 +0000
Message-ID: <114747.c791972962@nixpkgs.nixlore.dev>
In-Reply-To: <114747@nixpkgs.nixlore.dev>
References: <114747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114747#issuecomment-791972962
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added a separate commit reverting the cypari2 update that just landed on master, because it is causing test failures on aarch64. Upgrading cypari2 properly will be done on staging now that #115200 has been merged.
