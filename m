From: "poelzi" <poelzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rt-tests: init at 2.3
Date: Thu, 12 May 2022 11:22:11 +0000
Message-ID: <172330.c1124871734@nixpkgs.nixlore.dev>
In-Reply-To: <172330@nixpkgs.nixlore.dev>
References: <172330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172330#issuecomment-1124871734
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peng1999 the installer is quite strange and wants to place the python script inside the site-packages. I did not think anybody will run this as a python module but only use the bin symlink installed. I will look how to fix this if running this as a python module is that 
important.
