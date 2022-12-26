From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: olaris-server is missing ffmpeg dependency.
Date: Mon, 26 Dec 2022 21:44:30 +0000
Message-ID: <207877.c1365477011@nixpkgs.nixlore.dev>
In-Reply-To: <207877@nixpkgs.nixlore.dev>
References: <207877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207877#issuecomment-1365477011
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact it looks like it needs a custom https://gitlab.com/olaris/ffmpeg image as it passes arguments that only exist on the modified version.
