From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmake config for pytorch seems to be broken
Date: Fri, 30 Oct 2020 15:40:38 +0000
Message-ID: <102146.c719628529@nixpkgs.nixlore.dev>
In-Reply-To: <102146@nixpkgs.nixlore.dev>
References: <102146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102146#issuecomment-719628529
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is caused by splitting of the outputs :(. You could try to remove `outputs` from the derivation and see if it works then. If that solves the problem, we probably have to patch the CMake files.
