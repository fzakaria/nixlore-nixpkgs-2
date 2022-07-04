From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `yt-dlp` won't build on a headless box
Date: Mon, 04 Jul 2022 11:27:55 +0000
Message-ID: <179938.c1173705936@nixpkgs.nixlore.dev>
In-Reply-To: <179938@nixpkgs.nixlore.dev>
References: <179938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179938#issuecomment-1173705936
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you have ``environment.noXlibs`` set to true then set it to false. It is known to cause a lot of problems.
