From: "Isomorph70" <Isomorph70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: foomatic-db-engine missing database
Date: Thu, 08 Jun 2023 18:55:20 +0000
Message-ID: <236450.c1583169206@nixpkgs.nixlore.dev>
In-Reply-To: <236450@nixpkgs.nixlore.dev>
References: <236450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236450#issuecomment-1583169206
X-GitHub-Login: Isomorph70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I am aware this is a hard case. But I did use it under Linux some years ago. 

Someone figured out that you could use the drivers from Fuji_Xerox-DocuPrint_C525_A_AP-1.0-1.i386.tar,
but the filters in this file is 32bit, so they don't work on 64bit architecture. 

So I was wondering if I could use foomatic-ppd-to-xml on the ppd from this archive, and then use the xml to generate a new ppd file that hopefully use some modern filters. 

I am also new to NixOs, and I have found that working on hard problems force you to dig deep, and then you usually end up
leaning a lot.
