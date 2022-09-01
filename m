From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: Add cuda option
Date: Thu, 01 Sep 2022 18:17:16 +0000
Message-ID: <189321.c1234626573@nixpkgs.nixlore.dev>
In-Reply-To: <189321@nixpkgs.nixlore.dev>
References: <189321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189321#issuecomment-1234626573
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should clarify:
* In `*-bin` situations where we need to patch existing binaries/libraries we use RUNPATH patching, but
* when building from source `cudaPackages` are handled as good ole fashioned `buildInputs`.
