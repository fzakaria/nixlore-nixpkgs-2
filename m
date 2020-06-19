From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sequoia: unbreak on darwin
Date: Fri, 19 Jun 2020 13:51:39 +0000
Message-ID: <91056.c646648395@nixpkgs.nixlore.dev>
In-Reply-To: <91056@nixpkgs.nixlore.dev>
References: <91056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91056#issuecomment-646648395
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove "[WIP]" from title to make ofBorg build the package, from the readme:

> If the title of a PR begins with WIP:, contains [WIP] anywhere, or has the 2.status: work-in-progress label, its packages are not built automatically. Note: Marking a PR as a draft does not prevent automatic builds.

I guess I'm not allowed to, but let's try:
@ofBorg build sequoia
