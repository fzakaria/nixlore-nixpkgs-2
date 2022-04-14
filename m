From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [21.11] Can't Compose Email in Evolution (WebKitGtk issue)
Date: Thu, 14 Apr 2022 16:50:49 +0000
Message-ID: <168645.c1099398173@nixpkgs.nixlore.dev>
In-Reply-To: <168645@nixpkgs.nixlore.dev>
References: <168645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168645#issuecomment-1099398173
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unable to reproduce when running evolution from 5db92536331da585eafa2aa55ce232ac900c9e9d:

![Evolution compose](https://user-images.githubusercontent.com/705123/163435388-9c2ac904-9ca5-4901-873d-f0611ec6ebc4.png)

Could you perhaps try to run `G_MESSAGES_DEBUG=all evolution` in the command line and see if anything sticks out?

And maybe also https://trac.webkit.org/wiki/WebKitGTK/Debugging#Loggingsupport.
