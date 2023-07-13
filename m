From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Papirus-icon-theme LibreOffice Calc wrong icon
Date: Thu, 13 Jul 2023 09:36:05 +0000
Message-ID: <231862.c1633902558@nixpkgs.nixlore.dev>
In-Reply-To: <231862@nixpkgs.nixlore.dev>
References: <231862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231862#issuecomment-1633902558
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So basically the sed expression should be _in the other direction_ now? I am fine merging it trusting the submitter's word that the submitted fix indeed works, of course.

I am even fine if the main expressions stays as it is with a TODO comment to drop the sed during the next bump, and it's just the wrapper that does the necessary magic (quick but annoying churnable things going to the wrapper reduces the debugging pain…)
