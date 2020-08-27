From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] numpy: set runtime_library_dirs too
Date: Thu, 27 Aug 2020 22:03:03 +0000
Message-ID: <96423.c682213650@nixpkgs.nixlore.dev>
In-Reply-To: <96423@nixpkgs.nixlore.dev>
References: <96423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96423#issuecomment-682213650
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the issue was it never got added to the RPATH. So it compiles correctly but then the dlopen fails.
