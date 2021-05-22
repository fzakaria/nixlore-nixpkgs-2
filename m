From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: add output `wheel`
Date: Sat, 22 May 2021 10:30:47 +0000
Message-ID: <122573.c846388674@nixpkgs.nixlore.dev>
In-Reply-To: <122573@nixpkgs.nixlore.dev>
References: <122573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122573#issuecomment-846388674
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure anymore if this should be merged. Considering that we want to separate wheel building and installing into separate derivations, it feels unnecessary to introduce UI changes now which would have to be deprecated later again.
