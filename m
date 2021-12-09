From: "larsr" <larsr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python's ctypes broken on macOS Big Sur
Date: Thu, 09 Dec 2021 10:05:38 +0000
Message-ID: <105038.c989699824@nixpkgs.nixlore.dev>
In-Reply-To: <105038@nixpkgs.nixlore.dev>
References: <105038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105038#issuecomment-989699824
X-GitHub-Login: larsr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bergkvist https://github.com/NixOS/nixpkgs/pull/146477 was only in the staging branch, not in nixpkgs-unstable or master, and it was removed again six days ago.

The motivation for the removal was that this is fixed in python 3.9.7 (which is true), but history shows that we were unable to just upgrade to 3.9.7.  
There must be some communication missing here.
Perhaps the patch should be kept until a successful upgrade to 3.9.7 is possible? 

Here is the history for cpython/3.9 in the staging branch
https://github.com/NixOS/nixpkgs/commits/staging/pkgs/development/interpreters/python/cpython/3.9


(There is no patch in nixpkgs-unstable: 
https://github.com/NixOS/nixpkgs/tree/nixpkgs-unstable/pkgs/development/interpreters/python/cpython/3.9 )
