From: "Chickensoupwithrice" <Chickensoupwithrice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VCV Rack 1.1.6 install broken because of a failed dependency download
Date: Tue, 15 Sep 2020 12:51:38 +0000
Message-ID: <98003.c692693323@nixpkgs.nixlore.dev>
In-Reply-To: <98003@nixpkgs.nixlore.dev>
References: <98003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98003#issuecomment-692693323
X-GitHub-Login: Chickensoupwithrice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that the commit no longer exists on that bitbucket repo. 
The latest commit appears to be https://bitbucket.org/jpommier/pffft/commits/74d7261be17cf659d5930d4830609406bd7553e3

Replacing rev with the above listed commit does grab the file and the build completes.
