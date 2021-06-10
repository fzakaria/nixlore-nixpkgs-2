From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OBS v27 segfaults on start
Date: Thu, 10 Jun 2021 07:45:12 +0000
Message-ID: <126410.c858393995@nixpkgs.nixlore.dev>
In-Reply-To: <126410@nixpkgs.nixlore.dev>
References: <126410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126410#issuecomment-858393995
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I can confirm that adding a Browser scene (then quitting OBS, then opening it again) will cause a segfault. Actually adding the scene does not cause any problems, although I was unable to get it to render anything.
