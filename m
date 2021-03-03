From: "cript0nauta" <cript0nauta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Develop local Python package not working since setuptools upgrade
Date: Wed, 03 Mar 2021 03:17:35 +0000
Message-ID: <108525.c789396143@nixpkgs.nixlore.dev>
In-Reply-To: <108525@nixpkgs.nixlore.dev>
References: <108525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108525#issuecomment-789396143
X-GitHub-Login: cript0nauta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still working on a fix for this issue. A workaround is to manually add a site.py file inside the temp environment, as setuptools did in older versions. 

I contacted the author of the setuptools change for help, in order to make a less hacky fix than this. Here is the discussion: https://github.com/pypa/setuptools/issues/2165.
