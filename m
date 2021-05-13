From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New Package Request: ArchiveBox
Date: Thu, 13 May 2021 14:38:16 +0000
Message-ID: <122793.c840605852@nixpkgs.nixlore.dev>
In-Reply-To: <122793@nixpkgs.nixlore.dev>
References: <122793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122793#issuecomment-840605852
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pirate I am volunteering to do it. I have made a WIP version and one thing complicates the packaging process a bit – your django version requirement. Will things break if we supply django `3.2` (instead of django `<3.2,>=3.1.3`)?
