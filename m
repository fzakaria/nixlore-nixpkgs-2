From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to work around dynamic linking problems caused by glibc updates
Date: Thu, 02 Jun 2022 12:52:21 +0000
Message-ID: <170897.c1144828100@nixpkgs.nixlore.dev>
In-Reply-To: <170897@nixpkgs.nixlore.dev>
References: <170897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170897#issuecomment-1144828100
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, ideally you just update the impure stuff on your system to line up with whatever nixpkgs provides at the moment. Preloading the right version *for a specific binary* (not globbaly) can be a good workaround if that's not attainable.
