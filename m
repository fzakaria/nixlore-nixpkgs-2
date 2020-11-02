From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capitaine-cursors: fix build with inkscape => 1.0
Date: Mon, 02 Nov 2020 21:39:45 +0000
Message-ID: <102526.c720739860@nixpkgs.nixlore.dev>
In-Reply-To: <102526@nixpkgs.nixlore.dev>
References: <102526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102526#issuecomment-720739860
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The error comes from a missing `fonts.conf` file if I remember correctly, which can be fixed using `FONTCONFIG_FILE = makeFontsConf { fontDirectories = [ ]; };` if I copied the right line.

That worked, thanks!
