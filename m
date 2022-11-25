From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimageTools: remove python2 from FHS env
Date: Fri, 25 Nov 2022 11:43:57 +0000
Message-ID: <202767.c1327375430@nixpkgs.nixlore.dev>
In-Reply-To: <202767@nixpkgs.nixlore.dev>
References: <202767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202767#issuecomment-1327375430
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They were copied out of the Steam FHS by @tilpner in the initial implementation.

I'd say we just drop python2 from the closure entirely and see if anyone complains. They can then add it to their specific package only.
