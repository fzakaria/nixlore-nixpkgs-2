From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.pytest-xdist: add hook to add flags
Date: Thu, 31 Mar 2022 07:34:49 +0000
Message-ID: <166486.c1084204758@nixpkgs.nixlore.dev>
In-Reply-To: <166486@nixpkgs.nixlore.dev>
References: <166486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166486#issuecomment-1084204758
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not relevant right now, but in case `checkInputs` gets split into a `checkNativeInputs` and `checkInputs` we may need to have this library in both in order to have the hook run. Though I am not sure about that.
