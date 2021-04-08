From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lcdproc: do not show the GPL on every start
Date: Thu, 08 Apr 2021 10:04:32 +0000
Message-ID: <118772.c815632184@nixpkgs.nixlore.dev>
In-Reply-To: <118772@nixpkgs.nixlore.dev>
References: <118772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118772#issuecomment-815632184
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Valid point. In this particular case, I'd argue that this isn't about a personal preference but increased usability though. 

IMHO, upstream should be fixed - why do you want to spam 15 lines every time the daemon starts which just makes it harder to spot actual error. I was doing some work on lcdproc and just wanted to get this fix in quickly instead of waiting for the whole thing to be finished.
