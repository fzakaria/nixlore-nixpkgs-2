From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.opencv should also export the wrapper packages
Date: Mon, 31 Jan 2022 15:39:50 +0000
Message-ID: <157397.c1025913135@nixpkgs.nixlore.dev>
In-Reply-To: <157397@nixpkgs.nixlore.dev>
References: <157397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157397#issuecomment-1025913135
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would probably be easiest to have just a stub setup.py, and just have a meta package which exports the 4 packages built by https://github.com/opencv/opencv-python

`opencv-contrib-python` should be produced only if opencv is built with the contrib extensions. 

I guess this would be easier if it is all evaluated from inside opencv package
