From: "cwyc" <cwyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antimony: add desktop item
Date: Sun, 30 May 2021 21:59:20 +0000
Message-ID: <124891.c851067504@nixpkgs.nixlore.dev>
In-Reply-To: <124891@nixpkgs.nixlore.dev>
References: <124891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124891#issuecomment-851067504
X-GitHub-Login: cwyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the tip. 
The desktop file references the mime type application/x-antimony, but the mime type isn't defined anywhere. I've created an xml definition file, and file association should work now, though it seems like something that should be included in the upstream repo.
