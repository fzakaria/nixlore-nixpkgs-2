From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monkeys-audio: Fix compilation using an older version of gcc
Date: Sat, 07 May 2022 18:31:16 +0000
Message-ID: <171682.c1120260551@nixpkgs.nixlore.dev>
In-Reply-To: <171682@nixpkgs.nixlore.dev>
References: <171682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171682#issuecomment-1120260551
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Thanks for finding that link. I probably got the tarball from the old link using Hydra's cache.
2. Perhaps the modern version of this software has changed the license. The text of the license file in the downloaded tarball is:

```
                 Monkey's Audio Source Code License Agreement

License Agreement

1. The Monkey's Audio SDK and source code can be freely used to add APE format
playback, encoding, or tagging support to any product, free or commercial.  Use
of the code for proprietary efforts that don't support the official APE format
require written consent of the author.

2. Monkey's Audio source can be included in GPL and open-source software,
although Monkey's Audio itself will not be subjected to external licensing
requirements or other viral source restrictions.

3. Code changes and improvements must be contributed back to the Monkey's Audio
project free from restrictions or royalties for the sake of the common good,
unless exempted by express written consent of the author.

4. Any source code, ideas, or libraries used must be plainly acknowledged in
the software using the code.

5. Although the software has been tested thoroughly, the author is in no way
responsible for damages due to bugs or misuse. 

6. If you do not completely agree with all of the previous stipulations, you
must cease using this source code and remove it from your storage device.

                                        

   All rights not expressly granted here are reserved by Matthew T. Ashland.

                                        

 - All materials and programs copyrighted Â©2000-2006 by Matthew T. Ashland -

                           - All rights reserved. -

```

Sounds sort of free to me, but not LGPL.
