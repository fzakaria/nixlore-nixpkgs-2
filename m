From: "ishan9299" <ishan9299@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnvim crashes outside Nixos
Date: Thu, 27 Aug 2020 04:45:05 +0000
Message-ID: <96340.c681431126@nixpkgs.nixlore.dev>
In-Reply-To: <96340@nixpkgs.nixlore.dev>
References: <96340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96340#issuecomment-681431126
X-GitHub-Login: ishan9299
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally the applications having problems with opengl don't even launch outside Nixos. The Issue is happening due to missing librsvg libs so wouldn't adding that as dependency solve the issue?
